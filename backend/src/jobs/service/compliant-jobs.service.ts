import { Collections, Events } from "@app/shared";
import { BadRequestException, ConflictException, Inject, Injectable, Logger, NotFoundException } from "@nestjs/common";
import { OnEvent } from "@nestjs/event-emitter";
import { Job } from "../entities/schema/job.schema";
import { CreateCompliantJobDto } from "../dto/compliant-jobs/create-compliant-job.dto";
import { InjectModel } from "@nestjs/mongoose";
import { Model, Types } from "mongoose";
import { CompliantJob, JobInfo } from "../entities/schema/compliant-job.schema";
import { JobsService } from "./jobs.service";
import { ServicesService } from "src/services/service/services.service";
import { AddCompliantJobDto } from "../dto/compliant-jobs/add-compliant-job.dto";
import { UpdateCompliantJobDto } from "../dto/compliant-jobs/update-compliant-job.dto";
import { Cron, CronExpression } from "@nestjs/schedule";
import { DateTime } from "luxon";
import { CreateJobDto } from "../dto/create-job.dto";

@Injectable()
export class CompliantJobsService {

    private populateQuery = [
        {
            path: 'createdFrom',
            select: 'name',
        },
        {
            path: 'jobs.service',
            select: 'name vertical',
            populate: {
                path: 'vertical',
                select: 'name'
            }
        },
        {
            path: 'jobs.account',
            select: 'name picture',
        },
        {
            path: 'jobs.createdJob',
            select: 'name jobId status'
        },
        {
            path: 'updatedBy',
            select: 'name profilePicture'
        }
    ];

    constructor(
        @InjectModel(Collections.compliantJobs) private readonly compliantJobModel: Model<CompliantJob>,
        @Inject(JobsService) private readonly jobsService: JobsService,
        @Inject(ServicesService) private readonly servicesService: ServicesService,
    ) { }

    async create(createCompliantJobDto: CreateCompliantJobDto, by?: string): Promise<CompliantJob> {
        // TODO: Add authorization.

        const existingCompliantJob = await this.compliantJobModel.findOne({ _id: createCompliantJobDto.job });

        if (existingCompliantJob) throw new ConflictException('Compliant job already exists try edit that.');

        const job = await this.jobsService.findOne(createCompliantJobDto.job);
        if (!job) throw new BadRequestException('Job not found');

        const service = await this.servicesService.findOne(job.service);
        if (!service) throw new BadRequestException('Service not found');

        const compliantServices = service.compliantServices?.services;
        if (!compliantServices || compliantServices.length === 0) throw new BadRequestException('Service has no compliant services.');

        const compliantJob = new this.compliantJobModel();

        compliantJob._id = job._id;
        compliantJob.createdFrom = job._id;
        compliantJob.updatedBy = by || job.createdBy;

        for await (const service of compliantServices) {
            const compliantJobInfo = new JobInfo();
            compliantJobInfo.service = service;
            compliantJobInfo.account = job.account._id;
            compliantJob.jobs.push(compliantJobInfo);
        }

        await compliantJob.save();

        return await compliantJob.populate(this.populateQuery);
    }

    async findOne(id: Types.ObjectId): Promise<CompliantJob> {
        const compliantJob = await this.compliantJobModel.findById(id).populate(this.populateQuery);

        if (!compliantJob) throw new NotFoundException('Compliant job not found');

        return compliantJob;
    }

    async addService(jobId: Types.ObjectId, addCompliantJobDto: AddCompliantJobDto, by?: string): Promise<CompliantJob> {

        const compliantJob = await this.compliantJobModel.findById(jobId);

        if (!compliantJob) throw new BadRequestException('Compliant job not found');

        const service = await this.servicesService.findOne(addCompliantJobDto.service);

        if (!service) throw new BadRequestException('Service not found');

        const compliantJobInfo = new JobInfo();
        compliantJobInfo.service = addCompliantJobDto.service;
        compliantJobInfo.account = addCompliantJobDto.account;
        compliantJobInfo.serviceFor = addCompliantJobDto.serviceFor;
        compliantJobInfo.serviceRemark = addCompliantJobDto.serviceRemark;
        compliantJobInfo.startAt = addCompliantJobDto.startAt;
        compliantJobInfo.dueAt = addCompliantJobDto.dueAt;
        compliantJob.jobs.push(compliantJobInfo);

        await compliantJob.save();

        return await compliantJob.populate(this.populateQuery);
    }

    async removeService(jobId: Types.ObjectId, compliantsJobId: Types.ObjectId, by?: string): Promise<CompliantJob> {
        const compliantJob = await this.compliantJobModel.findOneAndUpdate({ _id: jobId, "jobs._id": compliantsJobId }, {
            $pull: { jobs: { _id: compliantsJobId } }
        }, { new: true }).populate(this.populateQuery);

        if (!compliantJob) throw new BadRequestException('Compliant job not found');

        return compliantJob;
    }

    async updateService(jobId: Types.ObjectId, compliantsJobId: Types.ObjectId, updateCompliantJobDto: UpdateCompliantJobDto, by?: string): Promise<CompliantJob | null> {

        const compliantJob = await this.compliantJobModel.findOne({ _id: jobId });

        if (!compliantJob) throw new BadRequestException('Job not found');

        const compliantJobInfo = compliantJob.jobs.find(job => job._id.equals(compliantsJobId));

        if (!compliantJobInfo) throw new BadRequestException('Compliant job not found');

        if (compliantJobInfo.isCreated) throw new BadRequestException('Cannot update created job');


        const updatedCompliantJob = await this.compliantJobModel.findOneAndUpdate({ _id: jobId, "jobs._id": compliantsJobId }, {
            $set: {
                "jobs.$.service": updateCompliantJobDto.service ?? compliantJobInfo.service,
                "jobs.$.account": updateCompliantJobDto.account ?? compliantJobInfo.account,
                "jobs.$.serviceFor": updateCompliantJobDto.serviceFor ?? null,
                "jobs.$.serviceRemark": updateCompliantJobDto.serviceRemark ?? null,
                "jobs.$.startAt": updateCompliantJobDto.startAt ?? compliantJobInfo.startAt,
                "jobs.$.dueAt": updateCompliantJobDto.dueAt ?? compliantJobInfo.dueAt,
            }
        }, { new: true }).populate(this.populateQuery);

        return updatedCompliantJob;
    }

    @OnEvent(Events.jobCreated)
    async handleJobCreatedEvent(populatedJob: Job) {
        try {
            const createCompliantJobDto: CreateCompliantJobDto = new CreateCompliantJobDto();
            createCompliantJobDto.job = populatedJob._id;
            await this.create(createCompliantJobDto);
        } catch (error) {
            Logger.error(error);
        }
    }

    @Cron(CronExpression.EVERY_DAY_AT_2AM, { timeZone: 'Asia/Kolkata' })
    @Cron(CronExpression.EVERY_DAY_AT_4AM, { timeZone: 'Asia/Kolkata' })
    async createCompliantJobs() {

        const currentTime = DateTime.now();

        const endOfToday = currentTime.plus({ days: 1 }).endOf('day').toJSDate();

        const pendingJobs = await this.compliantJobModel.find({
            "isCompleted": false,
            "jobs.isCreated": false,
            "jobs.startAt": { $lte: endOfToday }
        });

        for await (const job of pendingJobs) {
            let hasAnyFailed = false;
            for await (const jobInfo of job.jobs) {
                if (!jobInfo.isCreated && jobInfo.startAt <= endOfToday) {
                    const jobInfoIndex = job.jobs.findIndex(jobInfo => jobInfo._id.equals(jobInfo._id));
                    try {
                        const createdJob = await this.createJobFromJobInfo(job, jobInfo);
                        // Update to JobInfo of Job.
                        jobInfo.createdJob = createdJob._id;
                        jobInfo.isCreated = true;
                    } catch (error) {
                        Logger.error(`Unable to create job from job: ${job._id} \n Error: ${error}`);
                        hasAnyFailed = true;
                        jobInfo.error = error.message;
                    }
                    job.jobs[jobInfoIndex] = jobInfo;
                    await job.save();
                } else {
                    Logger.log(`Compliant Job already created for job: ${job._id} and jobInfo: ${jobInfo._id}`);
                }
            }
            job.isCompleted = !hasAnyFailed;
            await job.save();
        }

        Logger.log(`Total Compliant jobs: ${pendingJobs.length} \n Cron: ${currentTime.toFormat('yyyy-MM-dd HH:mm:ss')} \n Jobs: ${pendingJobs}`);
    }

    async createJobFromJobInfo(job: CompliantJob, jobInfo: JobInfo) {

        const createJobDto: CreateJobDto = new CreateJobDto();
        createJobDto.account = jobInfo.account._id.toString();
        createJobDto.createdFrom = job._id.toString();
        createJobDto.dueAt = jobInfo.dueAt;
        createJobDto.service = jobInfo.service?._id.toString();
        createJobDto.serviceFor = jobInfo.serviceFor;
        createJobDto.serviceRemark = jobInfo.serviceRemark;
        createJobDto.startAt = jobInfo.startAt;

        return await this.jobsService.create(createJobDto, job.updatedBy);
    }

}