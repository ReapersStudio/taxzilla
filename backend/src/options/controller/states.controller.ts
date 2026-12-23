import { Controller, Get, Post, Body, Param, Delete, Query, Put, UseGuards, HttpException, HttpStatus, Logger } from '@nestjs/common';
import { StatesService } from '../service/states.service';
import { CreateStateDto } from '../dto/state/create-state.dto';
import { UpdateStateDto } from '../dto/state/update-state.dto';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { GetStatesDto } from '../dto/state/get-states.dto';


@Controller(Routes.optionsStates)
export class StatesController {
  constructor(private readonly statesService: StatesService) { }


  @Post()
  @Policy(Policies.optionsStateCreateState)
  @UseGuards(AuthnGuard, AuthzGuard)
  async create(@Body() createStateDto: CreateStateDto) {
    try {
      const createdState = await this.statesService.create(createStateDto);
      return {
        message: 'State created successfully',
        data: createdState
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating state',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Get()
  async findAll(@Query() getStatesDto: GetStatesDto) {
    try {
      const states = await this.statesService.findAll(getStatesDto);
      return {
        message: 'States fetched successfully',
        data: states
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching states',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Get(':id')
  @Policy(Policies.optionsStateViewStates)
  @UseGuards(AuthnGuard, AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const state = await this.statesService.findOne(id, isActive);
      return {
        message: 'State fetched successfully',
        data: state
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching state',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put(':id')
  @Policy(Policies.optionsStateEditState)
  @UseGuards(AuthnGuard, AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateStateDto: UpdateStateDto) {
    try {
      const state = await this.statesService.update(id, updateStateDto);
      return {
        message: 'State updated successfully',
        data: state
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating state',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put(':id/activate')
  @Policy(Policies.optionsStateActivateState)
  @UseGuards(AuthnGuard, AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedState = await this.statesService.updateActivate(id, true);

      if (activatedState == null) {
        throw new HttpException('Can\'t find state or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'State activated successfully',
        data: activatedState
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating state',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsStateDeactivateState)
  @UseGuards(AuthnGuard, AuthzGuard)
  async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedState = await this.statesService.updateActivate(id, false);

      if (deletedState == null) {
        throw new HttpException('Can\'t find state or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'State deactivated successfully',
        data: deletedState
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating state',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
