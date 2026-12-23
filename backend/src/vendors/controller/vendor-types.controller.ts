import { Body, Controller, Delete, Get, HttpException, HttpStatus, Logger, Param, Post, Put, Query, Req, UseGuards } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, CustomRequest, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { VendorTypesService } from '../service/vendor-types.service';
import { CreateVendorTypeDto } from '../dto/vendor-type/create-vendor-type.dto';
import { UpdateVendorTypeDto } from '../dto/vendor-type/update-vendor-type.dto';
import { GetVendorTypesDto } from '../dto/vendor-type/get-vendor-types.dto';

@Controller(Routes.optionsVendorTypes)
//@UseGuards(AuthnGuard)
export class VendorTypesController {

  constructor(private readonly vendorTypesService: VendorTypesService) { }

  @Post()
  @Policy(Policies.optionsVendorTypeCreateVendorType)
  //@UseGuards(AuthzGuard)
  async create(@Body() createVendorTypeDto: CreateVendorTypeDto, @Req() request: CustomRequest) {
    //if (request.user == undefined) {
    //  throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
    //}
    try {
      const createdVendorType = await this.vendorTypesService.create(createVendorTypeDto, 'local_test_user');
      return {
        message: 'Vendor type created successfully',
        data: createdVendorType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating vendor type.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.optionsVendorTypeViewVendorTypes)
  //@UseGuards(AuthzGuard)
  async findAll(@Query() getVendorTypesDto: GetVendorTypesDto) {
    try {
      const vendorTypes = await this.vendorTypesService.findAll(getVendorTypesDto);
      return {
        message: 'Vendor types fetched successfully',
        data: vendorTypes
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching vendor types',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.optionsVendorTypeViewVendorTypes)
  //@UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const vendorType = await this.vendorTypesService.findOne(id, isActive);
      return {
        message: 'Vendor type fetched successfully.',
        data: vendorType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching Vendor type',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Put(':id')
  @Policy(Policies.optionsVendorTypeEditVendorType)
  //@UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateVendorTypeDto: UpdateVendorTypeDto) {
    try {
      const vendorType = await this.vendorTypesService.update(id, updateVendorTypeDto);
      return {
        message: 'Vendor type updated successfully.',
        data: vendorType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating vendor type.', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.optionsVendorTypeActivateVendorType)
  //@UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedVendorType = await this.vendorTypesService.updateActivate(id, true);

      if (activatedVendorType == null) {
        throw new HttpException('Can\'t find Vendor type or already activated.', HttpStatus.BAD_REQUEST)
      }
      return {
        message: 'Vendor type activated successfully',
        data: activatedVendorType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating vendor type',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsVendorTypeDeactivateVendorType)
  //@UseGuards(AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedVendorType = await this.vendorTypesService.updateActivate(id, false);

      if (deletedVendorType == null) {
        throw new HttpException('Can\'t find Vendor type or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Vendor type deactivated successfully',
        data: deletedVendorType
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating vendor type.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
