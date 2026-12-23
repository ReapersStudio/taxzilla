import { Controller, Get, Post, Body, Param, Delete, Query, Put, HttpException, HttpStatus, UseGuards, Logger } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { GetSubIndustriesDto } from '../dto/sub-industry/get-sub-industries.dto';
import { CreateSubIndustryDto } from '../dto/sub-industry/create-sub-industry.dto';
import { UpdateSubIndustryDto } from '../dto/sub-industry/update-sub-industry.dto';
import { SubIndustriesService } from '../service/sub-industries.service';

@Controller(Routes.optionsSubIndustries)
@UseGuards(AuthnGuard)
export class SubIndustriesController {
  constructor(private readonly subIndustriesService: SubIndustriesService) { }


  @Post()
  @Policy(Policies.optionsSubIndustryCreateSubIndustry)
  @UseGuards(AuthzGuard)
  async create(@Body() createSubIndustryDto: CreateSubIndustryDto) {
    try {
      const createdSubIndustry = await this.subIndustriesService.create(createSubIndustryDto);
      return {
        message: 'Sub Industry created successfully',
        data: createdSubIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error creating sub industry', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get()
  @Policy(Policies.optionsSubIndustryViewSubIndustries)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getSubIndustriesDto: GetSubIndustriesDto) {
    try {
      const subIndustries = await this.subIndustriesService.findAll(getSubIndustriesDto);
      return {
        message: 'Sub Industries fetched successfully',
        data: subIndustries
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching sub industries',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.optionsSubIndustryViewSubIndustries)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const subSubIndustry = await this.subIndustriesService.findOne(id, isActive);
      return {
        message: 'Sub Industry fetched successfully',
        data: subSubIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching sub industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put(':id')
  @Policy(Policies.optionsSubIndustryEditSubIndustry)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateSubIndustryDto: UpdateSubIndustryDto) {
    try {
      const subSubIndustry = await this.subIndustriesService.update(id, updateSubIndustryDto);
      return {
        message: 'Sub Industry updated successfully',
        data: subSubIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating sub industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
  @Put(':id/activate')
  @Policy(Policies.optionsSubIndustryActivateSubIndustry)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedSubIndustry = await this.subIndustriesService.updateActivate(id, true);

      if (activatedSubIndustry == null) {
        throw new HttpException('Can\'t find subindustry or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Sub Industry activated successfully',
        data: activatedSubIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating sun industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsSubIndustryDeactivateSubIndustry)
  @UseGuards(AuthzGuard)
  async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedSubIndustry = await this.subIndustriesService.updateActivate(id, false);

      if (deletedSubIndustry == null) {
        throw new HttpException('Can\'t find subindustry or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'sub industry deactivated successfully',
        data: deletedSubIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating sub industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
