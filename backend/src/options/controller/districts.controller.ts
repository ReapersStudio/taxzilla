import { Controller, Get, Post, Body, Param, Delete, Query, Put, UseGuards, HttpException, HttpStatus, Logger } from '@nestjs/common';
import { DistrictsService } from '../service/districts.service';
import { CreateDistrictDto } from '../dto/district/create-district.dto';
import { UpdateDistrictDto } from '../dto/district/update-district.dto';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { GetDistrictsDto } from '../dto/district/get-districts.dto';

@Controller(Routes.optionsDistricts)
export class DistrictsController {
  constructor(private readonly districtsService: DistrictsService) { }


  @Post()
  @Policy(Policies.optionsDistrictCreateDistrict)
  @UseGuards(AuthnGuard, AuthzGuard)
  async create(@Body() createDistrictDto: CreateDistrictDto) {
    try {
      const createdDistrict = await this.districtsService.create(createDistrictDto);
      return {
        message: 'District created successfully',
        data: createdDistrict
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating district',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Get()
  async findAll(@Query() getDistrictsDto: GetDistrictsDto) {
    try {
      const districts = await this.districtsService.findAll(getDistrictsDto);
      return {
        message: 'Districts fetched successfully',
        data: districts
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching districts',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.optionsDistrictViewDistricts)
  @UseGuards(AuthnGuard, AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const district = await this.districtsService.findOne(id, isActive);
      return {
        message: 'District fetched successfully',
        data: district
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      return {
        message: error.message ?? 'Error fetching district',
        error: 'Fetch Error'
      }
    }
  }

  @Put(':id')
  @Policy(Policies.optionsDistrictEditDistrict)
  @UseGuards(AuthnGuard, AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateDistrictDto: UpdateDistrictDto) {
    try {
      const district = await this.districtsService.update(id, updateDistrictDto);
      return {
        message: 'District updated successfully',
        data: district
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating districts',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Put(':id/activate')
  @Policy(Policies.optionsDistrictActivateDistrict)
  @UseGuards(AuthnGuard, AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedDistrict = await this.districtsService.updateActivate(id, true);

      if (activatedDistrict == null) {
        throw new HttpException('Can\'t find District or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'District activated successfully',
        data: activatedDistrict
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating districts',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsDistrictDeactivateDistrict)
  @UseGuards(AuthnGuard, AuthzGuard)
  async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedDistrict = await this.districtsService.updateActivate(id, false);

      if (deletedDistrict == null) {
        throw new HttpException('Can\'t find District or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'District deactivated successfully',
        data: deletedDistrict
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating districts',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
