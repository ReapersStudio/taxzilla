import { Controller, Get, Post, Body, Param, Delete, Query, Put, UseGuards, HttpException, HttpStatus, Logger } from '@nestjs/common';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { CreateIndustryDto } from '../dto/industry/create-industry.dto';
import { UpdateIndustryDto } from '../dto/industry/update-industry.dto';
import { GetIndustriesDto } from '../dto/industry/get-industries.dto';
import { IndustriesService } from '../service/industries.service';

@Controller(Routes.optionsIndustries)
@UseGuards(AuthnGuard)
export class IndustriesController {
  constructor(private readonly industriesService: IndustriesService) { }


  /**
   * 
   * @param createIndustryDto 
   * @returns 
   */
  @Post()
  @Policy(Policies.optionsIndustryCreateIndustry)
  @UseGuards(AuthzGuard)
  async create(@Body() createIndustryDto: CreateIndustryDto) {
    try {
      const createdIndustry = await this.industriesService.create(createIndustryDto);
      return {
        message: 'Industry created successfully',
        data: createdIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  /**
   * 
   * @param getIndustriesDto 
   * @returns 
   */
  @Get()
  @Policy(Policies.optionsIndustryViewIndustries)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getIndustriesDto: GetIndustriesDto) {
    try {
      const industries = await this.industriesService.findAll(getIndustriesDto);
      return {
        message: 'Industries fetched successfully',
        data: industries
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  @Get(':id')
  @Policy(Policies.optionsIndustryViewIndustries)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const industry = await this.industriesService.findOne(id, isActive);
      return {
        message: 'Industry fetched successfully',
        data: industry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching industries',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  /**
   * 
   * @param id 
   * @param updateIndustryDto 
   * @returns 
   */
  @Put(':id')
  @Policy(Policies.optionsIndustryEditIndustry)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateIndustryDto: UpdateIndustryDto) {
    try {
      const industry = await this.industriesService.update(id, updateIndustryDto);
      return {
        message: 'Industry updated successfully',
        data: industry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  /** Activate industry
   * 
   * @param id 
   * @returns 
   */
  @Put(':id/activate')
  @Policy(Policies.optionsIndustryActivateIndustry)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedIndustry = await this.industriesService.updateActivate(id, true);

      if (activatedIndustry == null) {
        throw new HttpException('Can\'t find industry or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Industry activated successfully',
        data: activatedIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  /** Deactivate Industry
   * 
   * @param id 
   * @returns 
   */
  @Delete(':id/deactivate')
  @Policy(Policies.optionsIndustryDeactivateIndustry)
  @UseGuards(AuthzGuard)
  async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedIndustry = await this.industriesService.updateActivate(id, false);

      if (deletedIndustry == null) {
        throw new HttpException('Can\'t find industry or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Industry deactivated successfully',
        data: deletedIndustry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating industry',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
