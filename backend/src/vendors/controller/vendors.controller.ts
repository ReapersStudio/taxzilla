import { Body, Controller, Delete, Get, HttpException, HttpStatus, Logger, Param, ParseUUIDPipe, Post, Put, Query, Req, UseGuards } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, CustomRequest, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { VendorsService } from '../service/vendors.service';
import { CreateVendorDto } from '../dto/create-vendor.dto';
import { CreateVendorForUserDto } from '../dto/create-vendor-for-user.dto';
import { GetVendorsDto } from '../dto/get-vendors.dto';
import { UpdateVendorDto } from '../dto/update-vendor.dto';

@Controller(Routes.vendors)
//@UseGuards(AuthnGuard)
export class VendorsController {

  constructor(private readonly vendorsService: VendorsService) { }

  @Post()
  @Policy(Policies.externalVendorCreateVendor)
  //@UseGuards(AuthzGuard)
  async create(@Body() createVendorDto: CreateVendorDto, @Req() request: CustomRequest) {
    //if (request.user == undefined) {
    //  throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    //}
    try {
      const createdVendor = await this.vendorsService.create(createVendorDto, 'local_test_user');
      return {
        message: 'Vendor created successfully',
        data: createdVendor
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating vendor',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Post('forUser')
  @Policy(Policies.externalVendorCreateVendor)
  //@UseGuards(AuthzGuard)
  async createVendorForUser(@Body() createVendorForUserDto: CreateVendorForUserDto, @Req() request: CustomRequest) {
    if (request.user == undefined) {
      throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    }
    try {
      const createdVendor = await this.vendorsService.createVendorProfileForUser(createVendorForUserDto, request.user.username);
      return {
        message: 'Vendor created successfully',
        data: createdVendor
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating vendor',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Get()
  @Policy(Policies.externalVendorViewVendors)
  //@UseGuards(AuthzGuard)
  async findAll(@Query() getVendorsDto: GetVendorsDto) {
    try {
      const Vendor = await this.vendorsService.findAll(getVendorsDto);
      return {
        message: 'Vendor fetched successfully',
        data: Vendor
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching vendor',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.externalVendorViewVendors)
  //@UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseUUIDPipe) id: string, @Query('isActive') isActive: boolean) {
    try {
      const vendor = await this.vendorsService.findOne(id, isActive);
      return {
        message: 'Vendor fetched successfully',
        data: vendor
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching Vendor',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Put(':id')
  @Policy(Policies.externalVendorEditVendor)
 //@UseGuards(AuthzGuard)
  async update(@Param('id', ParseUUIDPipe) id: string, @Body() updateVendorDto: UpdateVendorDto) {
    try {
      const vendor = await this.vendorsService.update(id, updateVendorDto);
      return {
        message: 'Vendor updated successfully',
        data: vendor
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating vendor', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.externalVendorActivateVendor)
  //@UseGuards(AuthzGuard)
  async activate(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const activatedVendor = await this.vendorsService.updateActivate(id, true);

      if (activatedVendor == null) {
        throw new HttpException('Can\'t find Vendor or already activated.', HttpStatus.BAD_REQUEST)
      }
      return {
        message: 'Vendor activated successfully',
        data: activatedVendor
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating vendor',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.externalVendorDeactivateVendor)
  //@UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const deletedVendor = await this.vendorsService.updateActivate(id, false);

      if (deletedVendor == null) {
        throw new HttpException('Can\'t find Vendor or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Vendor deactivated successfully',
        data: deletedVendor
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating vendor',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
