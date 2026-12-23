import { Controller, Get, Body, HttpException, HttpStatus, Put, UseGuards, Delete, Post, Patch, Param, UploadedFile, ParseFilePipe, MaxFileSizeValidator, FileTypeValidator, UseInterceptors, Query, Logger } from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { Types } from 'mongoose';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { UpdateConfigDto } from '../dto/update-config.dto';
import { ConfigsService } from '../service/configs.service';
import { GetConfigsDto } from '../dto/get-configs.dto';
import { CreateTaskStatusDto } from '../dto/create-task-status.dto';
import { UpdateTaskStatusDto } from '../dto/update-task-status.dto';
import { DesignationRoleConfig } from '../entities/role-config.schema';

@Controller(Routes.configs)
export class ConfigsController {

  constructor(private readonly configsService: ConfigsService) { }

  @Get()
  async getConfigs(@Query() getConfigsDto: GetConfigsDto) {
    try {
      const fetchedConfig = await this.configsService.fetch(getConfigsDto.select);
      return {
        message: 'Config fetched successfully',
        data: fetchedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetch config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put('quoteOfTheDay')
  @Policy(Policies.organizationConfigEditQuoteOfTheDay)
  @UseGuards(AuthnGuard, AuthzGuard)
  async updateQuoteOfTheDay(@Body() updateConfigDto: UpdateConfigDto) {
    try {
      const updatedConfig = await this.configsService.update(updateConfigDto);
      return {
        message: 'Config updated successfully',
        data: updatedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put('prefixes')
  @Policy(Policies.organizationConfigEditPrefixes)
  @UseGuards(AuthnGuard, AuthzGuard)
  async updatePrefixes(@Body() updateConfigDto: UpdateConfigDto) {
    try {
      const updatedConfig = await this.configsService.update(updateConfigDto);
      return {
        message: 'Prefix updated successfully',
        data: updatedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put('roles')
  @Policy(Policies.organizationConfigEditRoles)
  @UseGuards(AuthnGuard, AuthzGuard)
  async updateRoles(@Body() updateConfigDto: DesignationRoleConfig) {
    try {
      const updatedConfig = await this.configsService.updateRoleConfig(updateConfigDto);
      return {
        message: 'Roles updated successfully',
        data: updatedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Post('taskStatus')
  @Policy(Policies.organizationConfigManageTaskStatus)
  @UseGuards(AuthnGuard, AuthzGuard)
  async createTaskStatus(@Body() createTaskStatusDto: CreateTaskStatusDto) {
    try {
      const updatedConfig = await this.configsService.createTaskStatus(createTaskStatusDto);
      return {
        message: 'Task created successfully',
        data: updatedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Patch('taskStatus/:id')
  @Policy(Policies.organizationConfigManageTaskStatus)
  @UseGuards(AuthnGuard, AuthzGuard)
  async updateTaskStatus(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateTaskStatusDto: UpdateTaskStatusDto) {
    try {
      const updatedConfig = await this.configsService.updateTaskStatus(id, updateTaskStatusDto);
      return {
        message: 'Config updated successfully',
        data: updatedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Patch('taskStatus/:id/activate')
  @Policy(Policies.organizationConfigManageTaskStatus)
  @UseGuards(AuthnGuard, AuthzGuard)
  async activateTaskStatus(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const updatedConfig = await this.configsService.updateActivateTaskStatus(id, true);
      return {
        message: 'Config updated successfully',
        data: updatedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Delete('taskStatus/:id')
  @Policy(Policies.organizationConfigManageTaskStatus)
  @UseGuards(AuthnGuard, AuthzGuard)
  async deleteTaskStatus(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const updatedConfig = await this.configsService.updateActivateTaskStatus(id, false);
      return {
        message: 'Config updated successfully',
        data: updatedConfig
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating config',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
