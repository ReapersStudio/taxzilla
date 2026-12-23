import { Controller, Post, Body, Get, Query, Param, HttpStatus, HttpException, Put, Delete, UseGuards, Req, Logger, InternalServerErrorException, UnauthorizedException } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes, CustomRequest } from '@app/shared';
import { Types } from 'mongoose';
import { CreateServiceDto } from '../dto/create-service.dto';
import { UpdateServiceDto } from '../dto/update-service.dto';
import { GetServicesDto } from '../dto/get-services.dto';
import { UpdateServicePricingDto } from '../dto/update-service-pricing.dto';
import { ServicesService } from '../service/services.service';
import { RejectServiceDto } from '../dto/reject-service.dto';
import { UpdateCompliantServiceDto } from '../dto/compliant/update-compliant-service.dto';
import { NextRecurrenceDto } from '../dto/next-recurrence.dto';


@Controller(Routes.services)
@UseGuards(AuthnGuard)
export class ServicesController {

  constructor(private readonly servicesService: ServicesService) { }

  @Post()
  @Policy(Policies.servicesServiceCreateService)
  @UseGuards(AuthzGuard)
  async createdService(@Body() createServiceDto: CreateServiceDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED);

      const createdservice = await this.servicesService.create(createServiceDto, request.user.username);
      return {
        message: "Service created sucessfully.",
        data: createdservice
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating service',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.servicesServiceViewServices)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getServicesDto: GetServicesDto) {
    try {
      const services = await this.servicesService.findAll(getServicesDto);
      return {
        message: 'Services fetched successfully.',
        data: services
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching services',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.servicesServiceViewServices)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const services = await this.servicesService.findOne(id, isActive);
      return {
        message: 'service fetched successfully',
        data: services
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching services',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Put(':id')
  @Policy(Policies.servicesServiceEditService)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateServiceDto: UpdateServiceDto) {
    try {
      const service = await this.servicesService.update(id, updateServiceDto);
      return {
        message: 'service updated successfully',
        data: service
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating service', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/pricing')
  @Policy(Policies.servicesServiceEditService)
  async updateServicePricing(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateServicePricingDto: UpdateServicePricingDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED);
      const service = await this.servicesService.updatePricing(id, updateServicePricingDto, request.user.username);
      return {
        message: 'Service updated successfully.',
        data: service
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating service', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Post(':id/compliant')
  @Policy(Policies.servicesServiceEditService)
  @UseGuards(AuthzGuard)
  async addCompliantService(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateCompliantServiceDto: UpdateCompliantServiceDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) throw new UnauthorizedException('Unauthorized');
      const service = await this.servicesService.addCompliantService(id, updateCompliantServiceDto, request.user.username);
      return {
        message: 'Compliant service added successfully.',
        data: service
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException('Error adding compliant service.')
    }
  }

  @Delete(':id/compliant')
  @Policy(Policies.servicesServiceEditService)
  @UseGuards(AuthzGuard)
  async removeCompliantService(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateCompliantServiceDto: UpdateCompliantServiceDto, @Req() request: CustomRequest) {
    try {
      if (!request.user) throw new UnauthorizedException('Unauthorized');
      const service = await this.servicesService.removeCompliantService(id, updateCompliantServiceDto, request.user.username);
      return {
        message: 'Compliant service removed successfully.',
        data: service
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException('Error removing compliant service.')
    }
  }



  @Put(':id/approve')
  @Policy(Policies.servicesServiceApproveService)
  async approveService(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const service = await this.servicesService.approveService(id);
      return {
        message: 'Service approved successfully.',
        data: service
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error approving service', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/reject')
  @Policy(Policies.servicesServiceApproveService)
  async rejectService(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() rejectServiceDto: RejectServiceDto) {
    try {
      const service = await this.servicesService.rejectService(id, rejectServiceDto);
      return {
        message: 'Service rejected successfully.',
        data: service
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error rejecting service', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.servicesServiceActivateService)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedService = await this.servicesService.updateActivate(id, true);

      if (activatedService == null) {
        throw new HttpException('Can\'t find service or already activated.', HttpStatus.BAD_REQUEST)
      }
      return {
        message: 'Service activated successfully',
        data: activatedService
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating service',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.servicesServiceDeactivateService)
  @UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedService = await this.servicesService.updateActivate(id, false);

      if (deletedService == null) {
        throw new HttpException('Can\'t find service or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Service deactivated successfully',
        data: deletedService
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating service',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Post(':id/next-recurrence')
  @Policy(Policies.servicesServiceViewServices)
  @UseGuards(AuthzGuard)
  async nextRecurrence(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() nextRecurrenceDto: NextRecurrenceDto) {
    try {
      const nextRecurrence = await this.servicesService.nextRecurrence(id, nextRecurrenceDto);
      return {
        message: 'Calculated next recurrence for service.',
        data: nextRecurrence
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new InternalServerErrorException(
        error.message ?? 'Error calculating next recurrence.'
      )
    }
  }



}
