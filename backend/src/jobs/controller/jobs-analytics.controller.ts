import { AuthnGuard, CustomRequest, Routes, handleAuthedRequest } from '@app/shared';
import { Controller, Get, Query, Req, UseGuards } from '@nestjs/common';
import { JobsAnalyticsEmployeeFilterDto, JobsAnalyticsFilterDto } from '../dto/jobs-analytics.dto';
import { JobsAnalyticsService } from '../service/jobs-analytics.service';

@Controller(`${Routes.jobs}/analytics`)
@UseGuards(AuthnGuard)
export class JobsAnalyticsController {

  constructor(
    private readonly jobsAnalyticsService: JobsAnalyticsService,
  ) { }

  @Get('employees')
  async employees(@Query() query: JobsAnalyticsEmployeeFilterDto, @Req() request: CustomRequest) {
    return handleAuthedRequest({
      request,
      data: () => this.jobsAnalyticsService.getEmployeeAnalytics(query),
      error: 'Error fetching employee analytics',
      success: 'Employee analytics fetched successfully',
    });
  }

  @Get('accounts')
  async accounts(@Query() query: JobsAnalyticsFilterDto, @Req() request: CustomRequest) {
    return handleAuthedRequest({
      request,
      data: () => this.jobsAnalyticsService.getAccountAnalytics(query),
      error: 'Error fetching account analytics',
      success: 'Account analytics fetched successfully',
    });
  }

  @Get('branches')
  async branches(@Query() query: JobsAnalyticsFilterDto, @Req() request: CustomRequest) {
    return handleAuthedRequest({
      request,
      data: () => this.jobsAnalyticsService.getBranchAnalytics(query),
      error: 'Error fetching branch analytics',
      success: 'Branch analytics fetched successfully',
    });
  }

  @Get('services')
  async services(@Query() query: JobsAnalyticsFilterDto, @Req() request: CustomRequest) {
    return handleAuthedRequest({
      request,
      data: () => this.jobsAnalyticsService.getServiceAnalytics(query),
      error: 'Error fetching service analytics',
      success: 'Service analytics fetched successfully',
    });
  }

}
