import { Controller, Get, Post, Body, Patch, Param, Delete, UseGuards, Req, HttpException, HttpStatus, Logger, Query } from '@nestjs/common';
import { AuthnGuard, AuthzGuard, CustomRequest, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { ReasonsService } from '../services/reasons.service';
import { CreateReasonDto } from '../dto/create-reason.dto';
import { UpdateReasonDto } from '../dto/update-reason.dto';
import { GetReasonDto } from '../dto/get-reason.dto';

@Controller(Routes.optionsReasons)
@UseGuards(AuthnGuard)
export class ReasonsController {

  constructor(private readonly reasonsService: ReasonsService) { }

  @Post()
  @Policy(Policies.optionsReasonCreateReason)
  @UseGuards(AuthzGuard)
  async create(@Body() createReasonDto: CreateReasonDto, @Req() request: CustomRequest) {
    try {
      const userId = request.user?.username;
      if (!userId) throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED);
      const reason = await this.reasonsService.create(createReasonDto, userId);
      return {
        message: 'Reason created successfully.',
        data: reason
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating reason.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.optionsReasonViewReasons)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getReasonDto: GetReasonDto) {
    try {
      const reasons = await this.reasonsService.findAll(getReasonDto);
      return {
        message: 'Reasons fetched successfully.',
        data: reasons
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error getting reasons.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.optionsReasonViewReasons)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const reason = await this.reasonsService.findOne(id);
      return {
        message: 'Reason fetched successfully.',
        data: reason
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error getting reason.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Patch(':id')
  @Policy(Policies.optionsReasonEditReason)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateReasonDto: UpdateReasonDto) {
    try {
      const updatedReason = await this.reasonsService.update(id, updateReasonDto);      
      return {
        message: 'Reason updated successfully.',
        data: updatedReason
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating reason.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsReasonDeactivateReason)
  @UseGuards(AuthzGuard)
  async deactivateReason(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deactivatedReason = await this.reasonsService.deactivate(id);      
      return {
        message: 'Reason deactivated successfully.',
        data: deactivatedReason
      }
    } catch (error) {
      Logger.error(error);

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating reason.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}