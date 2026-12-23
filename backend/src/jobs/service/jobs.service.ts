import { BadRequestException, HttpException, HttpStatus, Inject, Injectable, Logger, NotFoundException, UnauthorizedException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { DateTime } from 'luxon';
import { Cron, CronExpression } from '@nestjs/schedule';
import { delay } from 'rxjs';
import { Collections, currentFYPeriod, DocOfEntity, EventData, Events, ManagedBy, MigrateCROEvent, Note, PaginationResponse, Policies, ProcessAssignType, RepeatType, SortOrder } from '@app/shared';
import { JobStatus } from '@app/shared/model/enum/job-status.enum';
import { AccountsService } from 'src/accounts/service/accounts.service';
import { ConfigsService } from 'src/configs/service/configs.service';
import { DocumentModel } from 'src/documents/entities/document.schema';
import { EmployeesService } from 'src/employees/service/employees.service';
import { EmployeeDeactivatedEventDto } from 'src/employees/dto/employee-deactivated-event.dto';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';
import { EnquiryConfirmedEvent } from 'src/enquiries/dto/enquiry-confirmed.event';
import { GetServicesDto } from 'src/services/dto/get-services.dto';
import { ServicesService } from 'src/services/service/services.service';
import { CreateJobDto } from '../dto/create-job.dto';
import { UpdateJobDto } from '../dto/update-job.dto';
import { GetJobsDto, JobSortBy } from '../dto/get-jobs.dto';
import { JobCreatedForEnquiryEvent } from '../dto/job-created-for-enquiry.event';
import { UpdateJobStatusDto } from '../dto/update-job-status.dto';
import { Job } from '../entities/schema/job.schema';
import { RecurrenceHelper } from '../../utils/service/recurrence-helper';
import { PeriodRemarkHelper } from '../../utils/service/period-remark-helper';

@Injectable()
export class JobsService {

  private readonly populateQuery = [
    { path: 'account', select: 'name profile managedBy' },
    { path: 'agent', select: 'name profilePicture' },
    { path: 'assignedTo', select: 'name profilePicture' },
    { path: 'cancelInfo.cancelledBy', select: 'name profilePicture' },
    { path: 'createdBy', select: 'name profilePicture' },
    {
      path: 'notes', populate: {
        path: 'by', select: 'name profilePicture'
      }
    },
    { path: 'cro', select: 'name profilePicture' },
    {
      path: 'service', select: 'name',
      populate: [{ path: 'vertical', select: 'name' }]
    }
  ];

  private readonly detailedPopulateQuery = [
    { path: 'account', select: 'name profile managedBy' },
    { path: 'agent', select: 'name profilePicture' },
    { path: 'assignedTo', select: 'name profilePicture' },
    { path: 'cancelInfo.cancelledBy', select: 'name profilePicture' },
    { path: 'createdBy', select: 'name profilePicture' },
    { path: 'cro', select: 'name profilePicture' },
    {
      path: 'service', select: 'name',
      populate: [{ path: 'vertical', select: 'name' }]
    },
    { path: 'process.assignTo', select: 'name profilePicture' },
    { path: 'process.croBasedAssignTo.cro', select: 'name profilePicture' },
    { path: 'process.croBasedAssignTo.pro', select: 'name profilePicture' },
    {
      path: 'notes', populate: {
        path: 'by', select: 'name profilePicture'
      }
    }
  ];

  constructor(
    @InjectModel(Collections.jobs) private readonly jobModel: Model<Job>,
    @Inject(AccountsService) private readonly accountsService: AccountsService,
    @Inject(ConfigsService) private readonly configsService: ConfigsService,
    @Inject(EmployeesService) private readonly employeesService: EmployeesService,
    @Inject(EmployeePermissionService) private readonly employeePermissionService: EmployeePermissionService,
    @Inject(ServicesService) private readonly servicesService: ServicesService,
    private readonly eventEmitter: EventEmitter2,
  ) { }


  /** Create a new Job
   * 
   * @param createJobDto
   * @param username
   * @returns
   */
  async create(createJobDto: CreateJobDto, username: string): Promise<Job> {

    try {

      createJobDto.createdBy = username;

      const creatingEmployee = await this.employeesService.findOne(username, true);

      if (creatingEmployee) {
        createJobDto.branch = creatingEmployee.branch?._id.toString();
      }

      const account = await this.accountsService.findOne(new Types.ObjectId(createJobDto.account));
      if (!account) {
        throw new BadRequestException('Account not found');
      }

      const service = await this.servicesService.findOne(new Types.ObjectId(createJobDto.service));

      if (!service) {
        throw new BadRequestException('Service not found');
      }


      if (!service.isApproved) {
        throw new BadRequestException('Service was not approved.');
      }

      createJobDto.agent = account.managedBy == ManagedBy.agent ? account.agent : null;

      const currentTime = DateTime.now()

      const job = new this.jobModel(createJobDto);
      job.createdAt = createJobDto.startAt ?? currentTime.toJSDate();

      if (!job.parent) {
        const jobId = createJobDto.jobId ?? await this.createJobId(job.createdAt);

        job.jobId = jobId;
      }

      if (createJobDto.jobId && !createJobDto.startAt) {
        throw new BadRequestException('Start At is required when jobId is provided');
      }

      job.name = `${service?.name} for ${account?.name} (#${job.jobId})`;
      job.cro = account.cro;
      job.recurrence = service.recurAt;
      job.repeatType = service.repeatType;
      job.process = service.process;
      job.status = createJobDto.status ?? JobStatus.incomplete;

      job.assignedTo = await this.getAssignedTo(job);

      if (job.repeatType == RepeatType.renewal || job.repeatType == RepeatType.recurring) {
        const startAt = DateTime.fromJSDate(createJobDto.dueAt ?? job.createdAt);
        const nextOccurrence = RecurrenceHelper.getNextOccurrence(job.recurrence, startAt);
        const nextOccurrenceDueAt = RecurrenceHelper.generateDueDate(job.process.dueAt, nextOccurrence);
        job.nextOccurrence = nextOccurrence.toJSDate();
        job.nextOccurrenceDueAt = nextOccurrenceDueAt.toJSDate();
        job.canRecur = createJobDto.canRecur ?? true;
      }

      // Generate period remark for recurring jobs
      if (!job.periodRemark && (job.repeatType == RepeatType.renewal || job.repeatType == RepeatType.recurring) && service.recurPeriod) {
        const startDate = DateTime.fromJSDate(job.createdAt);
        job.periodRemark = PeriodRemarkHelper.generatePeriodRemark(service.recurPeriod, startDate);
      }

      if (job.process.dueAt) {
        job.dueAt = createJobDto.dueAt ?? (RecurrenceHelper.generateDueDate(job.process.dueAt, DateTime.fromJSDate(job.createdAt)));
      } else {
        job.dueAt = new Date();
      }

      await job.save();

      const populatedJob = await job.populate(this.populateQuery);

      this.eventEmitter.emit(
        Events.jobCreated,
        populatedJob,
      );

      return populatedJob;
    }
    catch (error) {
      if (error.code == 11000) {
        throw new BadRequestException('Job ID already exists');
      }
      throw new BadRequestException(error.message);
    }
  }

  async createJobId(jobDate: Date): Promise<string> {

    const jobFY = currentFYPeriod(jobDate);

    const totalJobs = await this.jobModel.countDocuments({
      createdAt: {
        $gte: jobFY.start,
        $lt: jobFY.end
      },
      parent: null,
      jobId: { $ne: null }
    });

    const defaultPrefix = `${jobFY.start.getFullYear()}-`;
    let jobsPrefix = defaultPrefix;

    const configs = await this.configsService.fetch(['jobsPrefix']);
    const currentFY = currentFYPeriod();

    jobsPrefix = jobFY.start.toDateString() == currentFY.start.toDateString() ? configs?.jobsPrefix ?? defaultPrefix : defaultPrefix;

    return jobsPrefix + (totalJobs + 1).toString().padStart(6, '0');
  }

  async getAssignedTo(job: Job): Promise<string[]> {
    let assignedTo: string[] = [];
    if (job.process.assignType == ProcessAssignType.direct && job.process.assignTo != undefined) {
      assignedTo = [job.process.assignTo];
    } else if (job.process.assignType == ProcessAssignType.croBased) {
      const account: any = await this.accountsService.findOne(job.account._id, true);
      if (account) {
        console.log(JSON.stringify(job.process.croBasedAssignTo), "croBasedAssignTo");
        console.log(JSON.stringify(account.cro), "account.cro");
        // Filter the cro based on `process.croBasedAssignTo`.
        const croForJob = job.process.croBasedAssignTo.find(assignTo => (assignTo.cro as any)._id == account.cro?._id);

        if (croForJob) {
          assignedTo = [(croForJob.pro as any)._id];
        }
      }
    } else {
      Logger.log(job.process.assignTo, "assign");
      Logger.error(`Invalid process assign type: ${job.process.assignType}`);
      throw new BadRequestException('Invalid process assign type');
    }

    return assignedTo;
  }


  /** Find all jobs.
   * 
   * @param getJobsDto 
   * @returns 
   */
  async findAll(getJobsDto: GetJobsDto, userId: string): Promise<PaginationResponse<Job[]>> {

    let query: any = {};

    query.parent = getJobsDto.parent ? new Types.ObjectId(getJobsDto.parent) : null;
    if (getJobsDto.account) query.account = { $in: getJobsDto.account.map(account => new Types.ObjectId(account)) };
    if (getJobsDto.agent) query.agent = getJobsDto.agent.length > 0 ? { $in: getJobsDto.agent } : { $in: getJobsDto.agent };
    if (getJobsDto.canRecur != undefined) query.canRecur = getJobsDto.canRecur;
    if (getJobsDto.jobId) query.jobId = new RegExp(getJobsDto.jobId, 'i');
    if (getJobsDto.documentStatus) query.documentStatus = { $in: getJobsDto.documentStatus };
    if (getJobsDto.paymentStatus) query.paymentStatus = { $in: getJobsDto.paymentStatus };
    if (getJobsDto.status) query.status = { $in: getJobsDto.status };
    if (getJobsDto.isActive != undefined) query.isActive = getJobsDto.isActive;
    if (getJobsDto.startBefore) query.createdAt = { $lte: new Date(getJobsDto.startBefore) };
    if (getJobsDto.endBefore) query.dueAt = { $lte: new Date(getJobsDto.endBefore) };

    /// Date filters
    if (getJobsDto.createdAtBefore && getJobsDto.createdAtAfter) {
      query.createdAt = { $gte: new Date(getJobsDto.createdAtAfter), $lte: new Date(getJobsDto.createdAtBefore) };
    } else if (getJobsDto.createdAtBefore) {
      query.createdAt = { $lte: new Date(getJobsDto.createdAtBefore) };
    } else if (getJobsDto.createdAtAfter) {
      query.createdAt = { $gte: new Date(getJobsDto.createdAtAfter) };
    }

    if (getJobsDto.dueAtBefore && getJobsDto.dueAtAfter) {
      query.dueAt = { $gte: new Date(getJobsDto.dueAtAfter), $lte: new Date(getJobsDto.dueAtBefore) };
    } else if (getJobsDto.dueAtBefore) {
      query.dueAt = { $lte: new Date(getJobsDto.dueAtBefore) };
    } else if (getJobsDto.dueAtAfter) {
      query.dueAt = { $gte: new Date(getJobsDto.dueAtAfter) };
    }


    /// Cancel info filters
    if (getJobsDto.isCancelled != undefined) query['cancelInfo.isCancelled'] = getJobsDto.isCancelled ? true : { $ne: true };


    /// Service and Vertical filters
    if (getJobsDto.vertical) {
      const getServicesDto = new GetServicesDto();
      getServicesDto.vertical = getJobsDto.vertical;
      getServicesDto.limit = 1000; // TODO: Make this dynamic based on the number of services.
      const services = await this.servicesService.findAll(getServicesDto);

      query.service = { $in: services.items.map(service => service._id) };
    }

    if (getJobsDto.service) query.service = { $in: getJobsDto.service.map(id => new Types.ObjectId(id)) };

    const canViewAllJobs = await this.employeePermissionService.getPermission(userId, Policies.workJobViewAllJobs);

    if (!canViewAllJobs) {
      const canViewOwnJob = await this.employeePermissionService.getPermission(userId, Policies.workJobViewOwnJobs);
      if (!canViewOwnJob) {
        throw new Error('You are not authorized to view jobs');
      }
      query.$or = [{ cro: userId }, { assignedTo: userId }];
    } else {
      if (getJobsDto.assignedTo) query.assignedTo = { $in: getJobsDto.assignedTo };
      if (getJobsDto.cro) query.cro = { $in: getJobsDto.cro };
    }

    let jobMatchPipeline = [
      {
        $match: query
      }
    ]

    let pagenatedAggregationPipeline: any = [
      ...jobMatchPipeline
    ];

    const sort = {
      [`${getJobsDto.sortBy}`]: getJobsDto.sortOrder == SortOrder.asc ? 1 : -1
    };


    if (getJobsDto.sortBy == JobSortBy.assignedTo) {
      pagenatedAggregationPipeline.push({
        $lookup: {
          from: Collections.users,
          localField: 'assignedTo',
          foreignField: '_id',
          as: 'assignedTo',
          pipeline: [
            {
              $project: {
                name: 1,
                profilePicture: 1
              }
            }
          ]
        }
      });
      pagenatedAggregationPipeline.push({
        $unwind: {
          path: '$assignedTo',
          preserveNullAndEmptyArrays: true
        }
      });
    }

    if (getJobsDto.sortBy == JobSortBy.cro) {
      pagenatedAggregationPipeline.push({
        $lookup: {
          from: Collections.users,
          localField: 'cro',
          foreignField: '_id',
          as: 'cro',
          pipeline: [
            {
              $project: {
                name: 1,
                profilePicture: 1
              }
            }
          ]
        }
      });
      pagenatedAggregationPipeline.push({
        $unwind: {
          path: '$cro',
          preserveNullAndEmptyArrays: true
        }
      });
    }

    if (getJobsDto.sortBy == JobSortBy.account) {
      pagenatedAggregationPipeline.push(
        {
          $lookup: {
            from: Collections.accounts,
            localField: 'account',
            foreignField: '_id',
            as: 'account',
            pipeline: [
              {
                $project: {
                  name: 1,
                  picture: 1,
                  managedBy: 1
                }
              }
            ]
          }
        },
        {
          $unwind: {
            path: '$account',
            preserveNullAndEmptyArrays: true
          }
        },
        {
          $lookup: {
            from: Collections.users,
            localField: 'agent',
            foreignField: '_id',
            as: 'agent',
            pipeline: [
              {
                $project: {
                  name: 1,
                  profilePicture: 1
                }
              }
            ]
          },
        },
        {
          $unwind: {
            path: '$agent',
            preserveNullAndEmptyArrays: true
          }
        },
        {
          $project: {
            _id: 1,
            name: 1,
            account: 1,
            agent: 1
          }
        });
    }

    if (getJobsDto.sortBy == JobSortBy.service || getJobsDto.sortBy == JobSortBy.vertical) {
      pagenatedAggregationPipeline.push({
        $lookup: {
          from: Collections.services,
          localField: 'service',
          foreignField: '_id',
          as: 'service',
          pipeline: [
            {
              $lookup: {
                from: Collections.optionsVerticals,
                localField: 'vertical',
                foreignField: '_id',
                as: 'vertical',
                pipeline: [
                  {
                    $project: {
                      name: 1,
                      _id: 1
                    }
                  }
                ]
              }
            },
            {
              $unwind: {
                path: '$vertical',
                preserveNullAndEmptyArrays: true
              }
            },
            {
              $project: {
                name: 1,
                vertical: 1
              }
            }
          ]
        }
      });
      pagenatedAggregationPipeline.push({
        $unwind: {
          path: '$service',
          preserveNullAndEmptyArrays: true
        }
      })
    }


    const matchedJobs = await this.jobModel.aggregate([
      ...pagenatedAggregationPipeline,
      { $sort: sort },
      { $skip: ((getJobsDto.page ?? 1) - 1) * (getJobsDto.limit ?? 10) },
      { $limit: getJobsDto.limit },
      {
        $project: {
          process: 0
        }
      }
    ]).collation({ locale: "en" });


    const jobs = await this.jobModel.populate(matchedJobs, this.populateQuery);


    let countAggregationPipeline = [
      ...jobMatchPipeline,
      {
        $count: 'count'
      }
    ];

    const totalCount = await this.jobModel.aggregate(countAggregationPipeline).exec();

    return {
      items: jobs,
      total: totalCount[0]?.count ?? 0,
      page: getJobsDto.page,
      limit: getJobsDto.limit
    };

  }


  /** Find a job by id.
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: Types.ObjectId, userId?: string, isActive?: boolean): Promise<Job | null> {
    let query: any = {};
    query._id = id;
    if (userId != null) {
      const canViewAllJobs = await this.employeePermissionService.getPermission(userId, Policies.workJobViewAllJobs);

      if (!canViewAllJobs) {
        const canViewOwnJob = await this.employeePermissionService.getPermission(userId, Policies.workJobViewOwnJobs);

        if (!canViewOwnJob) {
          throw new UnauthorizedException('You are not authorized to view jobs');
        }
        query.$or = [{ cro: userId }, { assignedTo: userId }, { createdBy: userId }]
      }
    }


    if (isActive !== undefined) {
      query.isActive = isActive;
    }

    const job = await this.jobModel.findOne(query).populate(this.detailedPopulateQuery).exec();

    return job;
  }


  /** Update a single job
   * 
   * @param id 
   * @param updateJobDto 
   * @param by 
   * @returns 
   */
  async update(id: Types.ObjectId, updateJobDto: UpdateJobDto, by: string): Promise<Job | null> {

    const job = await this.jobModel.findOne({ _id: id });

    if (!job) {
      throw new NotFoundException('Job not found');
    }

    const canEditAllJobs = await this.employeePermissionService.getPermission(by, Policies.workJobEditAllJob);

    if (!canEditAllJobs) {
      const canEditOwnJob = await this.employeePermissionService.getPermission(by, Policies.workJobEditOwnJob);
      if (!canEditOwnJob) {
        throw new UnauthorizedException('You are not authorized to edit jobs');
      }
      if (job.cro != by && job.createdBy != by && !job.assignedTo.includes(by)) {
        throw new UnauthorizedException('You are not authorized to edit this job');
      }
    }

    if (updateJobDto.nextOccurrence && updateJobDto.nextOccurrence != job.nextOccurrence) {
      const nextOccurrence = DateTime.fromJSDate(updateJobDto.nextOccurrence);
      updateJobDto.nextOccurrenceDueAt = RecurrenceHelper.generateDueDate(job.process.dueAt, nextOccurrence).toJSDate();
    }

    if (updateJobDto.dueAt && updateJobDto.dueAt != job.dueAt && job.repeatType == RepeatType.renewal) {
      const startAt = DateTime.fromJSDate(updateJobDto.dueAt);
      const nextOccurrence = RecurrenceHelper.getNextOccurrence(job.recurrence, startAt);
      const nextOccurrenceDueAt = RecurrenceHelper.generateDueDate(job.process.dueAt, nextOccurrence);
      updateJobDto.nextOccurrence = nextOccurrence.toJSDate();
      updateJobDto.nextOccurrenceDueAt = nextOccurrenceDueAt.toJSDate();
    }

    return this.jobModel.findOneAndUpdate(
      { _id: id },
      { ...updateJobDto, $push: { 'notes': { note: `Job updated`, by: by, data: updateJobDto } } },
      { new: true }).populate(this.detailedPopulateQuery).exec();
  }


  /** Update job status.
   * 
   * @param id 
   * @param updateJobStatusDto 
   * @param userId 
   * @returns 
   */
  async updateJobStatus(id: Types.ObjectId, updateJobStatusDto: UpdateJobStatusDto, updatedBy: string): Promise<Job | null> {
    const job = await this.jobModel.findOne({ _id: id }).exec();

    if (!job) {
      throw new HttpException('Job not found', HttpStatus.NOT_FOUND);
    }

    const canEditAllJobs = await this.employeePermissionService.getPermission(updatedBy, Policies.workJobEditAllJob);

    if (!canEditAllJobs) {
      const canEditOwnJob = await this.employeePermissionService.getPermission(updatedBy, Policies.workJobEditOwnJob);
      if (!canEditOwnJob) {
        throw new UnauthorizedException('You are not authorized to edit jobs');
      }
      if (job.cro != updatedBy && job.createdBy != updatedBy && !job.assignedTo.includes(updatedBy)) {
        throw new UnauthorizedException('You are not authorized to edit this job');
      }
    }

    job.status = updateJobStatusDto.status;

    const note = new Note();
    note.note = `Status changed to ${updateJobStatusDto.status}.`;
    note.by = updatedBy;
    job.notes.push(note);

    await job.save();
    const populatedJob = await job.populate(this.detailedPopulateQuery);

    this.eventEmitter.emit(
      Events.jobStatusChanged,
      populatedJob,
    );

    return populatedJob;
  }


  async cancelJob(id: Types.ObjectId, reason: string, cancelledBy: string): Promise<Job | null> {

    const job = await this.jobModel.findOne({ _id: id }).exec();

    if (!job) {
      throw new NotFoundException('Job not found');
    }

    if (job.cancelInfo?.isCancelled) {
      throw new BadRequestException('Job is already cancelled');
    }

    const cancelInfo = job.cancelInfo || {};
    cancelInfo.reason = reason;
    cancelInfo.isCancelled = true;
    cancelInfo.cancelledBy = cancelledBy;
    cancelInfo.cancelledAt = new Date();

    job.cancelInfo = cancelInfo;

    job.notes.push({ note: `Job cancelled.`, by: cancelledBy, data: { reason }, isAuto: false });

    await job.save();

    return job.populate(this.detailedPopulateQuery);
  }


  /** Update doc folder of a job.
   * 
   * @param jobId 
   * @param docFolder 
   * @returns 
   */
  async updateDocFolder(jobId: Types.ObjectId, docFolder: Types.ObjectId): Promise<Job | null> {
    const job = await this.jobModel.findOneAndUpdate({ _id: jobId }, {
      docFolder: docFolder
    }, { new: true })
      .populate(this.detailedPopulateQuery);

    return job;
  }


  /** Update job activate status.
 * 
 * @param id 
 * @param isActive 
 * @returns 
 */
  async updateActivate(id: Types.ObjectId, isActive: boolean = true, deactivateReason?: string): Promise<Job | null> {
    const job = await this.jobModel.findOne({ _id: new Types.ObjectId(id) }).exec();

    if (!job || job.isActive == isActive) {
      return null;
    }
    job.isActive = isActive;
    await job.save();
    return job.populate(this.detailedPopulateQuery);
  }


  /** Add note to job.
   * 
   * @param id 
   * @param note 
   * @param userId 
   * @returns 
   */
  async addNote(id: Types.ObjectId, note: string, addedBy: string): Promise<Job> {

    const job = await this.jobModel.findOne({ _id: id });

    if (!job) {
      throw new HttpException('Job not found', HttpStatus.NOT_FOUND);
    }

    job.notes.push({
      note: note,
      by: addedBy,
      isAuto: false
    })

    await job.save();

    return job.populate(this.detailedPopulateQuery);
  }


  /** Enquiry confirmed event handler.
   * 
   * @param enquiryConfirmedEvent 
   */
  @OnEvent(Events.enquiryConfirmed)
  async handleEnquiryConfirmedEvent(enquiryConfirmedEvent: EnquiryConfirmedEvent) {

    const createJobDto = new CreateJobDto();
    createJobDto.account = enquiryConfirmedEvent.enquiry.account._id.toString();
    createJobDto.agent = enquiryConfirmedEvent.enquiry.agent ?? null;
    createJobDto.service = enquiryConfirmedEvent.enquiry.service._id.toString();
    createJobDto.serviceFor = enquiryConfirmedEvent.enquiry.serviceFor;
    createJobDto.serviceRemark = enquiryConfirmedEvent.enquiry.serviceRemark;
    createJobDto.startAt = enquiryConfirmedEvent.enquiry.workPeriod?.startAt;
    createJobDto.dueAt = enquiryConfirmedEvent.enquiry.workPeriod?.endAt;

    const job = await this.create(createJobDto, enquiryConfirmedEvent.confirmedBy);

    const jobCreatedForEnquiryEvent: JobCreatedForEnquiryEvent = new JobCreatedForEnquiryEvent();
    jobCreatedForEnquiryEvent.enquiryId = enquiryConfirmedEvent.enquiry._id;
    jobCreatedForEnquiryEvent.jobId = job._id;

    this.eventEmitter.emit(Events.jobCreatedForEnquiry, jobCreatedForEnquiryEvent);
  }


  /** Job status updated event handler.
   * 
   * @param job 
   */
  @OnEvent(Events.jobStatusChanged)
  async handleJobStatusUpdatedEvent(job: Job) {
    switch (job.status) {
      case JobStatus.cancelled:
        this.handleJobStatusCancelledEvent(job);
        break;

      case JobStatus.toBeBilled:
        this.handleJobStatusToBeBilledEvent(job);
        break;

      case JobStatus.history:
        this.handleJobStatusHistoryEvent(job);
        break;

      default:
        break;
    }
  }


  async handleJobStatusCancelledEvent(job: Job) {
    this.eventEmitter.emit(Events.jobCancelled, job);
  }

  async handleJobStatusToBeBilledEvent(job: Job) {
    try {
      Logger.log(`Job to be billed: ${job._id}`);

      await this.jobModel.updateOne({ _id: job._id }, { $set: { 'updateInfo.billedAt': new Date() } });

    } catch (error) {
      Logger.error(error)
    }
  }

  async handleJobStatusHistoryEvent(job: Job) {
    try {
      Logger.log(`Job done: ${job._id}`);

      await this.jobModel.updateOne({ _id: job._id }, { $set: { 'updateInfo.historyAt': new Date() } });

    } catch (error) {
      Logger.error(error)
    }
  }



  /** When a fodler for job created update the folder id to job.
   * 
   * @param {DocumentModel} doc 
   */
  @OnEvent(Events.jobDocumentFolderCreated)
  async handleJobDocumentFolderCreated(doc: DocumentModel) {
    if (doc.docOf != null) {
      if (doc.docOf.entity == DocOfEntity.jobs) {
        await this.updateDocFolder(doc.docOf.id, doc._id);
      }
    }
  }


  /** Employee CRO migration event handler.
   *
   * @param MigrateCROEvent
   */
  @OnEvent(Events.employeeCROMigration)
  async handleEmployeeCROMigrationEvent(migrateCROEvent: MigrateCROEvent) {
    try {
      const jobsToMigrate = await this.jobModel.find({ cro: migrateCROEvent.data.oldCRO });

      // TODO: Update status in event.
      migrateCROEvent.data.jobs = jobsToMigrate.map(job => {
        const eventData = new EventData();
        eventData._id = job._id.toString();
        return eventData;
      });

      for (const job of jobsToMigrate) {
        job.cro = migrateCROEvent.data.newCRO;
        await job.save();
      }

    } catch (error) {
      Logger.error(error);
    }
  }


  @OnEvent(Events.employeeDeactivated)
  async handleEmployeeDeactivationEvent(employeeDeactivatedEventDto: EmployeeDeactivatedEventDto) {
    try {
      if (employeeDeactivatedEventDto.employee == null || employeeDeactivatedEventDto.migrateTo == null) {
        Logger.error("Employee or migrateTo is null.");
        return;
      }

      const assignedToMigrated = await this.jobModel.updateMany({
        assignedTo: employeeDeactivatedEventDto.employee._id,
        isActive: true,
      }, {
        $set: { "assignedTo.$": employeeDeactivatedEventDto.migrateTo }
      });

      Logger.log(`Jobs assigned to migrted: ${JSON.stringify(assignedToMigrated)}`);

    } catch (error) {
      Logger.error(error);
    }
  }


  /** Create jobs for active recurring jobs with next occurrence less than one day and greater than current time.
   * 
   */
  @Cron(CronExpression.EVERY_DAY_AT_1AM, { timeZone: 'Asia/Kolkata' })
  @Cron(CronExpression.EVERY_DAY_AT_3AM, { timeZone: 'Asia/Kolkata' })
  async handleUpcomingRecurringJob() {

    const currentTime = DateTime.now();

    const endOfToday = currentTime.endOf('day');

    const jobs = await this.jobModel.find({
      isActive: true,
      isRecurred: false,
      canRecur: true,
      nextOccurrence: { $lte: endOfToday }
    }).populate(this.detailedPopulateQuery).exec();

    for await (const job of jobs) {
      try {
        await this.createRecurringJobFromJob(job);
        job.isRecurred = true;
        await job.save();
        delay(100);
      } catch (error) {
        Logger.error(`Unable to create job from job: ${job._id} \n Error: ${error}`);
      }
    }

    Logger.log(`Total jobs: ${jobs.length} \n Cron: ${currentTime.toFormat('yyyy-MM-dd HH:mm:ss')} \n Jobs: ${jobs}`);
  }

  async createRecurringJobFromJob(job: Job) {
    const createJobDto: CreateJobDto = new CreateJobDto();
    createJobDto.account = job.account._id.toString();
    createJobDto.agent = job.agent;
    createJobDto.assignedTo = job.assignedTo;
    createJobDto.branch = job.branch?._id.toString();
    createJobDto.createdFrom = job._id.toString();
    createJobDto.cro = job.cro;
    createJobDto.dueAt = job.nextOccurrenceDueAt;
    createJobDto.name = job.name;
    createJobDto.recurrence = job.recurrence;
    createJobDto.repeatType = job.repeatType;
    createJobDto.service = job.service?._id.toString();
    createJobDto.serviceFor = job.serviceFor;
    createJobDto.serviceRemark = job.serviceRemark;
    createJobDto.startAt = job.nextOccurrence;

    return await this.create(createJobDto, job.createdBy);
  }

}