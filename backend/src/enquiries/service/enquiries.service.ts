import { BadRequestException, ForbiddenException, Inject, Injectable, Logger, NotFoundException } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Cron, CronExpression } from '@nestjs/schedule';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { DateTime } from 'luxon';
import { Model, Types } from 'mongoose';
import { Collections, currentFYPeriod, EnquiryStatus, EventData, Events, ManagedBy, MigrateCROEvent, Note, PaginationResponse, Policies, SortOrder } from '@app/shared';
import { ConfigsService } from 'src/configs/service/configs.service';
import { EmployeePermissionService } from 'src/employees/service/employee-permission.service';
import { UserService } from 'src/users/service/user.service';
import { CreateEnquiryDto } from '../dto/create-enquiry.dto';
import { UpdateEnquiryDto } from '../dto/update-enquiry.dto';
import { GetEnquiriesDto } from '../dto/get-enquiries.dto';
import { UpdateFollowupDto } from '../dto/update-followup.dto';
import { EnquiryConfirmedEvent } from '../dto/enquiry-confirmed.event';
import { UpdateEnquiryStatusDto } from '../dto/update-enquiry-status.dto';
import { JobCreatedForEnquiryEvent } from 'src/jobs/dto/job-created-for-enquiry.event';
import { EmployeesService } from 'src/employees/service/employees.service';
import { ServicesService } from 'src/services/service/services.service';
import { ServiceRejectedEventDto } from 'src/services/dto/service-rejected-event.dto';
import { AccountsService } from 'src/accounts/service/accounts.service';
import { Enquiry, PopulatedEnquiry } from '../entities/enquiry.schema';

@Injectable()
export class EnquiriesService {

  private readonly populateQuery = [
    {
      path: 'account', select: 'name profile managedBy'
    },
    { path: 'agent', select: 'name profilePicture' },
    {
      path: 'service', select: 'name', populate: [
        { path: 'vertical', select: 'name' }
      ]
    },
    { path: 'createdBy', select: 'name profilePicture' },
    { path: 'assignedTo', select: 'name profilePicture' },
    {
      path: 'notes', populate: {
        path: 'by', select: 'name profilePicture'
      }
    },
  ];

  constructor(
    @InjectModel(Collections.enquiries) private readonly enquiryModel: Model<Enquiry>,
    @Inject(AccountsService) private readonly accountsService: AccountsService,
    @Inject(ConfigsService) private readonly configsService: ConfigsService,
    @Inject(EmployeesService) private readonly employeeService: EmployeesService,
    @Inject(EmployeePermissionService) private readonly employeePermissionService: EmployeePermissionService,
    @Inject(ServicesService) private readonly servicesService: ServicesService,
    @Inject(UserService) private readonly userService: UserService,
    private readonly eventEmitter: EventEmitter2,
  ) { }


  /** Create an enquiry.
   * 
   * @param createEnquiryDto 
   * @param userId 
   * @returns 
   */
  async create(createEnquiryDto: CreateEnquiryDto, userId: string): Promise<PopulatedEnquiry[]> {
    createEnquiryDto.createdBy = userId;

    const creatingEmployee = await this.employeeService.findOne(userId, true);

    if (creatingEmployee) {
      createEnquiryDto.branch = creatingEmployee.branch?._id.toString();
    }

    const enquiredOn = DateTime.fromJSDate(createEnquiryDto.enquiredOn).set({ hour: 0, minute: 0 });
    const currentDate = DateTime.now();

    if (enquiredOn > currentDate) {
      throw new BadRequestException('Enquired on date cannot be a future date');
    }

    const account = await this.accountsService.findOne(new Types.ObjectId(createEnquiryDto.account), true);


    if (!account) {
      throw new BadRequestException('Unable to find the account');
    }

    createEnquiryDto.agent = account.managedBy == ManagedBy.agent ? account.agent : null;

    const configs = await this.configsService.fetch(['enquiriesPrefix']);
    const enquiriesPrefix = configs?.enquiriesPrefix ?? "ENQ-";
    // TODO: Makes services as mandatory service
    if (createEnquiryDto.services) {
      let enquiries: PopulatedEnquiry[] = [];

      for (const service of createEnquiryDto.services) {
        createEnquiryDto.service = service.service;
        createEnquiryDto.serviceFor = service.serviceFor;
        createEnquiryDto.serviceRemark = service.serviceRemark;
        const createdEnquiry = await this.createEnquiry(createEnquiryDto, enquiriesPrefix);
        enquiries.push(createdEnquiry);
        this.eventEmitter.emit(
          Events.enquiryCreated,
          createdEnquiry,
        );
      }

      return enquiries;
    }

    const createdEnquiry = await this.createEnquiry(createEnquiryDto, enquiriesPrefix);
    this.eventEmitter.emit(
      Events.enquiryCreated,
      createdEnquiry,
    );
    return [createdEnquiry];
  }

  async createEnquiry(createEnquiryDto: CreateEnquiryDto, enquiriesPrefix: string, tryCount: number = 1): Promise<PopulatedEnquiry> {
    try {
      const currentFY = currentFYPeriod();
      const totalEnquiries = await this.enquiryModel.countDocuments({
        createdAt: {
          $gte: currentFY.start,
          $lt: currentFY.end
        }
      });

      createEnquiryDto.enquiryId = enquiriesPrefix + (totalEnquiries + 1).toString().padStart(6, '0')

      const createdEnquiry = new this.enquiryModel(createEnquiryDto);
      await createdEnquiry.save();
      return await createdEnquiry.populate<PopulatedEnquiry>(this.populateQuery);
    } catch (error) {
      //  If mongoose duplicate key error recall this function else throw error.
      if (error.code === 11000 && tryCount < 3) {
        return this.createEnquiry(createEnquiryDto, enquiriesPrefix, tryCount + 1);
      } else {
        throw error;
      }
    }
  }

  /**
   * 
   * @param getEnquiriesDto
   * @returns 
   */
  async findAll(getEnquiriesDto: GetEnquiriesDto, userId: string): Promise<PaginationResponse<Enquiry[]>> {

    let enquiriesQuery: any = {};
    let verticalQuery: any = {};

    const canViewAllTasks = await this.employeePermissionService.getPermission(userId, Policies.salesEnquiryViewAllEnquiries);

    if (!canViewAllTasks) {
      const canViewOwnTask = await this.employeePermissionService.getPermission(userId, Policies.salesEnquiryViewOwnEnquiries);
      if (!canViewOwnTask) {
        throw new ForbiddenException('You are not authorized to view enquiries.');
      }
      enquiriesQuery.assignedTo = userId;
    } else if (getEnquiriesDto.assignedTo) {
      enquiriesQuery.assignedTo = { $in: getEnquiriesDto.assignedTo };
    }


    let sort: any = {};
    sort[`${getEnquiriesDto.sortBy}`] = getEnquiriesDto.sortOrder == SortOrder.asc ? 1 : -1;

    if (getEnquiriesDto.isActive != undefined) enquiriesQuery.isActive = getEnquiriesDto.isActive;
    if (getEnquiriesDto.account) {
      enquiriesQuery.account = { $in: getEnquiriesDto.account.map(id => new Types.ObjectId(id)) };
    }
    if (getEnquiriesDto.createdBy) {
      enquiriesQuery.createdBy = { $in: getEnquiriesDto.createdBy };
    }
    if (getEnquiriesDto.enquiryId) {
      enquiriesQuery.enquiryId = { $regex: getEnquiriesDto.enquiryId, $options: 'i' };
    }
    if (getEnquiriesDto.enquiredOnStartDate && getEnquiriesDto.enquiredOnEndDate) {
      enquiriesQuery.enquiredOn = {
        $gte: getEnquiriesDto.enquiredOnStartDate,
        $lte: getEnquiriesDto.enquiredOnEndDate
      };
    }
    if (getEnquiriesDto.followupStartDate && getEnquiriesDto.followupEndDate) {
      enquiriesQuery.followup = {
        $gte: getEnquiriesDto.followupStartDate,
        $lte: getEnquiriesDto.followupEndDate
      };
    }
    if (getEnquiriesDto.service) {
      enquiriesQuery.service = { $in: getEnquiriesDto.service.map(id => new Types.ObjectId(id)) };
    }
    if (getEnquiriesDto.status) {
      enquiriesQuery.status = { $in: getEnquiriesDto.status };
    }
    if (getEnquiriesDto.vertical) {
      verticalQuery['service.vertical'] = { $in: getEnquiriesDto.vertical.map(id => new Types.ObjectId(id)) };
    }
    if (getEnquiriesDto.agent) {
      enquiriesQuery.agent = { $in: getEnquiriesDto.agent };
    }

    if (getEnquiriesDto.managedBy) {
      enquiriesQuery.agent = getEnquiriesDto.managedBy == ManagedBy.taxzilla ? { $eq: null } : { $exists: true, $ne: null };
    }


    let matchAggregationPipeline: any = [
      {
        $match: enquiriesQuery
      }, {
        $project: {
          notes: 0,
          createdBy: 0,
        }
      }, {
        $lookup: {
          from: Collections.services,
          localField: 'service',
          foreignField: '_id',
          as: 'service',
          pipeline: [
            {
              $project: {
                _id: 1,
                vertical: 1,
                name: 1
              }
            }
          ]
        }
      }, {
        $unwind: {
          path: '$service',
          preserveNullAndEmptyArrays: false
        }
      }, {
        $match: verticalQuery
      }
    ];

    let pagenatedAggregationPipeline = [
      ...matchAggregationPipeline,
      {
        $lookup: {
          from: Collections.optionsVerticals,
          localField: 'service.vertical',
          foreignField: '_id',
          as: 'service.vertical',
          pipeline: [
            {
              $project: {
                _id: 1,
                name: 1
              }
            }
          ]
        }
      },
      {
        $unwind: {
          path: '$service.vertical',
          preserveNullAndEmptyArrays: false
        }
      },
      {
        $sort: sort
      },
      {
        $skip: (getEnquiriesDto.page - 1) * getEnquiriesDto.limit
      },
      {
        $limit: getEnquiriesDto.limit
      }
    ];

    let countAggregationPipeline = [
      ...matchAggregationPipeline,
      {
        $count: 'count'
      }
    ];

    const matchedData = await this.enquiryModel.aggregate(pagenatedAggregationPipeline).collation({ locale: "en" }).exec();

    const totalCount = await this.enquiryModel.aggregate(countAggregationPipeline).exec();

    const enquiries = await this.enquiryModel.populate(matchedData, this.populateQuery);

    return {
      items: enquiries,
      total: totalCount[0]?.count ?? 0,
      page: getEnquiriesDto.page,
      limit: getEnquiriesDto.limit,
    }
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: Types.ObjectId, isActive: boolean, by?: string): Promise<Enquiry | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    const enquiry = await this.enquiryModel.findOne(query).exec();

    if (enquiry == null) {
      throw new NotFoundException('Enquiry not found');
    }

    if (by != null) {

      const canViewAllTasks = await this.employeePermissionService.getPermission(by, Policies.salesEnquiryViewAllEnquiries);

      if (!canViewAllTasks) {
        const canViewOwnTask = await this.employeePermissionService.getPermission(by, Policies.salesEnquiryViewOwnEnquiries);
        if (!canViewOwnTask) {
          throw new ForbiddenException('You are not authorized to view enquiries.');
        }
        if (enquiry?.assignedTo != by) {
          throw new ForbiddenException('You are not authorized to view this enquiry.');
        }
      }

    }

    return await enquiry.populate(this.populateQuery);
  }


  /**
   * 
   * @param id 
   * @param updateEnquiryDto 
   * @param by 
   * @returns 
   */
  async update(id: Types.ObjectId, updateEnquiryDto: UpdateEnquiryDto, by: string): Promise<Enquiry | null> {

    const enquiry = await this.enquiryModel.findOne({ _id: id });

    if (!enquiry) {
      throw new NotFoundException('Enquiry not found');
    }
    const canEditAllEnquiries = await this.employeePermissionService.getPermission(by, Policies.salesEnquiryEditAllEnquiry);

    if (!canEditAllEnquiries) {
      const canEditOwnEnquiry = await this.employeePermissionService.getPermission(by, Policies.salesEnquiryEditOwnEnquiry);
      if (!canEditOwnEnquiry || enquiry.assignedTo != by) {
        throw new ForbiddenException('You are not authorized to edit enquiries.');
      }
    }

    if (updateEnquiryDto.enquiredOn != null && updateEnquiryDto.enquiredOn > (enquiry.createdAt ?? new Date())) {
      throw new BadRequestException('Enquired on date cannot be after enquiry created date.');
    }

    return this.enquiryModel.findOneAndUpdate({ _id: id }, updateEnquiryDto, { new: true }).populate(this.populateQuery).exec();
  }


  /** Update activation status.
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Enquiry | null> {
    const updatedEnquiry = await this.enquiryModel.findOne({ _id: id }).exec();

    if (!updatedEnquiry || updatedEnquiry.isActive == isActive) {
      return null;
    }
    updatedEnquiry.isActive = isActive;
    if (!isActive) {
      updatedEnquiry.closedOn = new Date();
    }
    await updatedEnquiry.save();
    return await updatedEnquiry.populate(this.populateQuery);
  }


  /**
   * 
   * @param id 
   * @param assignTo 
   * @returns 
   */
  async assignEmployee(id: Types.ObjectId, assignTo: string): Promise<Enquiry> {

    const assignToUser = await this.userService.findOne(assignTo, true);

    if (!assignToUser?.isEmployee) {
      throw new BadRequestException('Invalid user');
    }

    const enquiry = await this.enquiryModel.findOneAndUpdate({ _id: id }, {
      assignedTo: assignToUser._id
    }, { new: true }).populate(this.populateQuery);

    if (!enquiry) {
      throw new NotFoundException('Enquiry not found');
    }

    return enquiry;
  }


  /** Change the status of a Enquiry.
   * 
   * @param id 
   * @param status 
   * @param changedBy 
   * @returns 
   */
  async changeStatus(id: Types.ObjectId, updateEnquiryStatusDto: UpdateEnquiryStatusDto, changedBy: string): Promise<Enquiry> {

    const status = updateEnquiryStatusDto.status;

    const enquiry = await this.enquiryModel.findOne({ _id: id });

    if (!enquiry) {
      throw new NotFoundException('Enquiry not found');
    }

    if (!enquiry.assignedTo) {
      throw new BadRequestException('Assign employee to change status.');
    }

    // Checks for permission of user.
    if (enquiry.assignedTo != changedBy) {
      const havePermission = await this.employeePermissionService.getPermission(changedBy, Policies.salesEnquiryEditAllEnquiry);
      if (!havePermission) {
        throw new ForbiddenException('You are not authorized to change the status.');
      }
    }

    if (updateEnquiryStatusDto.status == enquiry.status) {
      throw new BadRequestException(`Enquiry is already in ${enquiry.status}.`);
    }


    enquiry.status = status;

    // Add auto created note
    const note = new Note();
    note.note = `Status changed to ${status}.`;
    note.by = changedBy;
    enquiry.notes.push(note);

    if (status == EnquiryStatus.ongoing) {
      enquiry.isActive = false;
      enquiry.closedOn = new Date();
      if (updateEnquiryStatusDto.workPeriod != null) {
        if (updateEnquiryStatusDto.workPeriod.startAt > updateEnquiryStatusDto.workPeriod.endAt) {
          throw new BadRequestException('End Date should come after Start Date.');
        }

        enquiry.workPeriod = updateEnquiryStatusDto.workPeriod;
      }

      const enquiryService = await this.servicesService.findOne(enquiry.service._id);

      if (!(enquiryService?.isApproved ?? false)) {
        throw new BadRequestException('Service was not approved.');
      }

    }

    // If cancelled, then deactivated enquiry.
    if (status == EnquiryStatus.cancelled) {
      enquiry.isActive = false;
      enquiry.closedOn = new Date();
      enquiry.cancelReason = updateEnquiryStatusDto.reason;
    }

    await enquiry.save();

    // Emit Enquiry Confirmed Event
    if (status == EnquiryStatus.ongoing) {
      const enquiryConfirmedEvent = new EnquiryConfirmedEvent();
      enquiryConfirmedEvent.enquiry = enquiry;
      enquiryConfirmedEvent.confirmedBy = changedBy;
      this.eventEmitter.emit(
        Events.enquiryConfirmed,
        enquiryConfirmedEvent,
      );
    }

    return await enquiry.populate(this.populateQuery);
  }


  /** Add note to enquiry
   * 
   * @param id 
   * @param note 
   * @param userId 
   * @returns 
   */
  async addNote(id: Types.ObjectId, note: string, addedBy: string): Promise<Enquiry> {

    const enquiry = await this.enquiryModel.findOne({ _id: id });

    if (!enquiry) {
      throw new NotFoundException('Enquiry not found');
    }

    enquiry.notes.push({
      note: note,
      by: addedBy,
      isAuto: false
    })

    await enquiry.save();

    return await enquiry.populate(this.populateQuery);
  }


  /**
   * 
   * @param id 
   * @param date 
   * @param by 
   * @returns 
   */
  async updateFollowupDate(id: Types.ObjectId, updateFollowupDto: UpdateFollowupDto, updatedBy: string): Promise<Enquiry> {

    const enquiry = await this.enquiryModel.findOne({ _id: id });

    if (!enquiry) {
      throw new NotFoundException('Enquiry not found');
    }

    if (enquiry.assignedTo != updatedBy) {

      const havePermission = await this.employeePermissionService.getPermission(updatedBy, Policies.salesEnquiryEditAllEnquiry);
      if (!havePermission) {
        throw new ForbiddenException('You are not authorized to change the followup date.');
      }

    }

    enquiry.followup = updateFollowupDto.followup;
    enquiry.status = EnquiryStatus.pending;

    const note = new Note();
    note.note = `Followup date updated to ${updateFollowupDto.followup.toLocaleDateString('en-GB')} due to ${updateFollowupDto.reason}`;
    note.by = updatedBy;
    enquiry.notes.push(note);

    await enquiry.save();

    return await enquiry.populate(this.populateQuery);
  }


  /** Update enquiry status to overdue for followup date crossed days.
   * 
   */
  @Cron(CronExpression.EVERY_30_MINUTES)
  async updateOverdueEnquiries() {
    const enquiries = await this.enquiryModel.updateMany(
      {
        followup: { $lt: Date.now() },
        status: EnquiryStatus.pending,
      }, {
      $set: {
        status: EnquiryStatus.overdue,
      },
      $push: {
        notes: {
          note: 'Followup date crossed.',
          isAuto: true,
        }
      }
    });

    Logger.log(`Updated Overdue Enquiries: ${enquiries.modifiedCount} ${JSON.stringify(enquiries)}`);
  }


  @OnEvent(Events.jobCreatedForEnquiry)
  async handleJobCreatedForEnquiryEvent(payload: JobCreatedForEnquiryEvent) {
    await this.enquiryModel.findByIdAndUpdate(payload.enquiryId, { jobId: payload.jobId }).exec();
  }

  

  @OnEvent(Events.serviceRejected)
  async handleServiceRejectedEvent(payload: ServiceRejectedEventDto) {
    await this.enquiryModel.updateMany({ service: payload.service._id }, { service: payload.replaceWith }).exec();
  }

  /** Employee CRO migration event handler.
   * 
   * @param migrateCROEvent 
   */
  @OnEvent(Events.employeeCROMigration)
  async handleEmployeeCROMigrationEvent(migrateCROEvent: MigrateCROEvent) {
    try {
      const newCRO = await this.userService.findOne(migrateCROEvent.data.newCRO, true);

      if (!newCRO) {
        Logger.error(`New user not found for handleEmployeeCROMigrationEvent ${migrateCROEvent._id}`);
        return;
      }

      const enquiriesToMigrate = await this.enquiryModel.find({ assignedTo: migrateCROEvent.data.oldCRO });

      // TODO: Update status in event.
      migrateCROEvent.data.enquiries = enquiriesToMigrate.map(enquiry => {
        const eventData = new EventData();
        eventData._id = enquiry._id.toString();
        return eventData;
      });

      for (const enquiry of enquiriesToMigrate) {
        enquiry.assignedTo = newCRO._id;
        await enquiry.save();
      }

    } catch (error) {
      Logger.error(error);
    }
  }

}