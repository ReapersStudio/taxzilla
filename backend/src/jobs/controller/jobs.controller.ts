import { Controller, Get, Post, Body, Patch, Param, Delete, UseGuards, Req, HttpException, HttpStatus, Query, Put, Logger, UnauthorizedException, InternalServerErrorException } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, CustomRequest, ParseObjectIdPipe, Routes, Policy, Policies, handleAuthedRequest } from '@app/shared';
import { Types } from 'mongoose';
import { CreateJobDto } from '../dto/create-job.dto';
import { UpdateJobDto } from '../dto/update-job.dto';
import { CreateNoteDto } from '../dto/create-note.dto';
import { UpdateJobStatusDto } from '../dto/update-job-status.dto';
import { JobsService } from '../service/jobs.service';
import { GetJobsSanitizedDto } from '../dto/get-jobs-sanitized.dto';
import { CompliantJobsService } from '../service/compliant-jobs.service';
import { CreateCompliantJobDto } from '../dto/compliant-jobs/create-compliant-job.dto';
import { AddCompliantJobDto } from '../dto/compliant-jobs/add-compliant-job.dto';
import { UpdateCompliantJobDto } from '../dto/compliant-jobs/update-compliant-job.dto';


@Controller(Routes.jobs)
@UseGuards(AuthnGuard)
export class JobsController {

  constructor(
    private readonly jobsService: JobsService,
    private readonly compliantJobsService: CompliantJobsService,
  ) { }


  @Post()
  async create(@Body() createJobDto: CreateJobDto, @Req() request: CustomRequest) {
    return handleAuthedRequest({
      request,
      data: () => this.jobsService.create(createJobDto, request.user!.username),
      error: 'Error creating job',
      success: 'Job created successfully',
    });
  }


  @Get()
  async findAll(@Query() getJobsDto: GetJobsSanitizedDto, @Req() request: CustomRequest) {
    return handleAuthedRequest({
      request,
      data: () => this.jobsService.findAll(getJobsDto, request.user!.username),
      error: 'Error fetching jobs',
      success: 'Jobs fetched successfully',
    });
  }


  @Get(':id')
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean, @Req() request: CustomRequest) {

    return handleAuthedRequest({
      request,
      data: () => this.jobsService.findOne(id, request.user!.username, isActive),
      error: 'Error fetching job',
      success: 'Job fetched successfully',
    });
  }


  @Patch(':id')
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateJobDto: UpdateJobDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }

    try {
      const job = await this.jobsService.update(id, updateJobDto, request.user.username);
      return {
        message: 'Job updated successfully',
        data: job
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating job', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Put(':id/status')
  async updateStatus(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateJobStatusDto: UpdateJobStatusDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }

    try {
      const job = await this.jobsService.updateJobStatus(id, updateJobStatusDto, request.user.username);
      return {
        message: 'Job updated successfully.',
        data: job
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating job', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Post(':id/compliant')
  async createCompliant(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Req() request: CustomRequest) {
    if (request.user == undefined) throw new UnauthorizedException();

    try {
      const createCompliantJobDto = new CreateCompliantJobDto();
      createCompliantJobDto.job = id;
      const job = await this.compliantJobsService.create(createCompliantJobDto, request.user.username);
      return {
        message: 'Compliant Job created successfully.',
        data: job
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException(error.message ?? 'Error creating compliant job.')
    }
  }

  @Get(':id/compliant')
  async getCompliant(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Req() request: CustomRequest) {
    if (request.user == undefined) throw new UnauthorizedException();

    try {
      return {
        message: 'Compliant Job fetched successfully.',
        data: await this.compliantJobsService.findOne(id)
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException(error.message ?? 'Error fetching compliant job.')
    }
  }


  @Post(':id/compliant/service')
  async addCompliantJob(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() addCompliantJobDto: AddCompliantJobDto, @Req() request: CustomRequest) {
    if (request.user == undefined) throw new UnauthorizedException();

    try {
      const job = await this.compliantJobsService.addService(id, addCompliantJobDto, request.user.username);
      return {
        message: 'Compliant Job added successfully.',
        data: job
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException(error.message ?? 'Error adding compliant job.')
    }
  }


  @Put(':jobId/compliant/:compliantJobId')
  async updateCompliantJob(@Param('jobId', ParseObjectIdPipe) jobId: Types.ObjectId, @Param('compliantJobId', ParseObjectIdPipe) compliantJobId: Types.ObjectId, @Body() updateComplianceDto: UpdateCompliantJobDto, @Req() request: CustomRequest) {
    if (request.user == undefined) throw new UnauthorizedException();

    try {
      const job = await this.compliantJobsService.updateService(jobId, compliantJobId, updateComplianceDto, request.user.username);
      return {
        message: 'Compliant job updated successfully.',
        data: job
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException(error.message ?? 'Error updating compliant job.')
    }
  }

  @Delete(':jobId/compliant/:compliantJobId')
  async removeCompliantJob(@Param('jobId', ParseObjectIdPipe) jobId: Types.ObjectId, @Param('compliantJobId', ParseObjectIdPipe) compliantJobId: Types.ObjectId, @Req() request: CustomRequest) {
    if (request.user == undefined) throw new UnauthorizedException();

    try {
      const job = await this.compliantJobsService.removeService(jobId, compliantJobId, request.user.username);
      return {
        message: 'Compliant job removed successfully.',
        data: job
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException(error.message ?? 'Error removing compliant job.')
    }
  }

  @Put(':id/activate')
  @Policy(Policies.workJobActivateJob)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedJob = await this.jobsService.updateActivate(id, true);

      if (activatedJob == null) {
        throw new HttpException('Can\'t find job or already activated.', HttpStatus.INTERNAL_SERVER_ERROR)
      }

      return {
        message: 'Job activated successfully',
        data: activatedJob
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error activating job.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.workJobDeactivateJob)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deactivatedJob = await this.jobsService.updateActivate(id, false);

      if (deactivatedJob == null) {
        throw new HttpException('Can\'t find job or already deactivated.', HttpStatus.INTERNAL_SERVER_ERROR)
      }

      return {
        message: 'Job deactivated successfully',
        data: deactivatedJob
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error deactivating job.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Post(':id/note')
  async addNote(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() createNoteDto: CreateNoteDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const job = await this.jobsService.addNote(id, createNoteDto.note, request.user.username);
      return {
        message: 'Note added successfully.',
        data: job
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating job.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

}
