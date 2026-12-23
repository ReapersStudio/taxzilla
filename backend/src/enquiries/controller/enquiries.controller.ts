import { Controller, Get, Post, Body, Param, Delete, UseGuards, HttpException, HttpStatus, Query, Put, Req, Logger, ParseUUIDPipe } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, CustomRequest, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { CreateNoteDto } from '../dto/create-note.dto';
import { GetEnquiriesDto } from '../dto/get-enquiries.dto';
import { UpdateFollowupDto } from '../dto/update-followup.dto';
import { UpdateEnquiryStatusDto } from '../dto/update-enquiry-status.dto';
import { CreateEnquiryDto } from '../dto/create-enquiry.dto';
import { UpdateEnquiryDto } from '../dto/update-enquiry.dto';
import { EnquiriesService } from '../service/enquiries.service';
import { GetAnalyticsOfEnquiriesByAgentDto } from '../dto/get-analytics-of-enquiries-by-agent.dto';
import { EnquiryAnalyticsService } from '../service/enquiry-analytics.service';
import { GetAnalyticsOfEnquiriesStatusByEmployeeDto } from '../dto/get-analytics-of-enquiries-status-by-employee.dto';

@Controller(Routes.enquiries)
@UseGuards(AuthnGuard)
export class EnquiriesController {

  constructor(
    private readonly enquiriesService: EnquiriesService,
    private readonly enquiryAnalyticsService: EnquiryAnalyticsService,
  ) { }


  @Post()
  @Policy(Policies.salesEnquiryCreateEnquiry)
  @UseGuards(AuthzGuard)
  async create(@Body() createEnquiryDto: CreateEnquiryDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const createdEnquiry = await this.enquiriesService.create(createEnquiryDto, request.user.username);
      return {
        message: 'Enquiry created successfully',
        data: createdEnquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error creating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get()
  async findAll(@Query() getEnquiriesDto: GetEnquiriesDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const enquiries = await this.enquiriesService.findAll(getEnquiriesDto, request.user.username);
      return {
        message: 'Enquiries fetched successfully',
        data: enquiries
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching enquiries', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get('analytics/enquiries-of-agent')
  @Policy(Policies.salesEnquiryViewOwnEnquiries)
  @UseGuards(AuthzGuard)
  async getEnquiriesOfAgent(@Query() getAnalyticsOfEnquiriesByAgentDto: GetAnalyticsOfEnquiriesByAgentDto) {
    try {
      const enquiries = await this.enquiryAnalyticsService.getEnquiriesOfAgentManagedAccounts(getAnalyticsOfEnquiriesByAgentDto);
      return {
        message: 'Enquiry analytics fetched successfully.',
        data: enquiries
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching enquiry analytics.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Get('analytics/enquiries-of-employee')
  @Policy(Policies.salesEnquiryViewOwnEnquiries)
  @UseGuards(AuthzGuard)
  async getEnquireiesofEmployee(@Query() getAnalyticsOfEnquiriesStatusByEmployeeDto: GetAnalyticsOfEnquiriesStatusByEmployeeDto) {
    try {
      const enquiries = await this.enquiryAnalyticsService.getAnalyticsOfEnquiriesByEmployee(getAnalyticsOfEnquiriesStatusByEmployeeDto);
      return {
        message: `Enquiry for Employee fetched  successfully`,
        data: enquiries
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching enquiry analytics.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Get('analytics/enquiries-by-agent')
  async getEnquiriesByAgent(@Query() getAnalyticsOfEnquiriesByAgentDto: GetAnalyticsOfEnquiriesByAgentDto) {
    try {
      const enquiries = await this.enquiryAnalyticsService.getAnalyticsOfEnquiriesByAgent(getAnalyticsOfEnquiriesByAgentDto);
      return {
        message: `Enquiries by agent fetched successfully`,
        data: enquiries,
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? `Error in fetching enquiry analytics.`,
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean, @Req() req: CustomRequest) {
    try {
      if (req.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const enquiry = await this.enquiriesService.findOne(id, isActive, req.user?.username);

      return {
        message: 'Enquiry fetched successfully',
        data: enquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }

  }


  @Put(':id')
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateEnquiryDto: UpdateEnquiryDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const enquiry = await this.enquiriesService.update(id, updateEnquiryDto, request.user.username);
      return {
        message: 'Enquiry updated successfully',
        data: enquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Put(':id/assignEmployee')
  @Policy(Policies.salesEnquiryAssignEmployee)
  @UseGuards(AuthzGuard)
  async assignEmployee(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body('assignTo', ParseUUIDPipe) assignTo: string) {
    try {
      const enquiry = await this.enquiriesService.assignEmployee(id, assignTo);
      return {
        message: 'Enquiry assigned successfully',
        data: enquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/status')
  async changeStatus(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateEnquiryStatusDto: UpdateEnquiryStatusDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const enquiry = await this.enquiriesService.changeStatus(id, updateEnquiryStatusDto, request.user.username);
      return {
        message: 'Enquiry status updated successfully',
        data: enquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Post(':id/note')
  async addNote(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() createNoteDto: CreateNoteDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const enquiry = await this.enquiriesService.addNote(id, createNoteDto.note, request.user.username);
      return {
        message: 'Note added successfully',
        data: enquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/followup')
  async updateFollowup(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateFollowupDto: UpdateFollowupDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }

    try {
      const enquiry = await this.enquiriesService.updateFollowupDate(id, updateFollowupDto, request.user.username);
      return {
        message: 'Followup updated successfully',
        data: enquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.salesEnquiryActivateEnquiry)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedEnquiry = await this.enquiriesService.updateActivate(id, true);

      if (activatedEnquiry == null) {
        throw new HttpException('Can\'t find enquiry or already activated.', HttpStatus.INTERNAL_SERVER_ERROR)
      }

      return {
        message: 'Enquiry activated successfully',
        data: activatedEnquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error activating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.salesEnquiryDeactivateEnquiry)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deactivatedEnquiry = await this.enquiriesService.updateActivate(id, false);

      if (deactivatedEnquiry == null) {
        throw new HttpException('Can\'t find enquiry or already deactivated.', HttpStatus.INTERNAL_SERVER_ERROR)
      }

      return {
        message: 'Enquiry deactivated successfully',
        data: deactivatedEnquiry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error deactivating enquiry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

}
