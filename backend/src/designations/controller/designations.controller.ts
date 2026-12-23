import { Controller, Get, Post, Body, Param, Delete, Query, Put, HttpException, HttpStatus, UseGuards, Logger } from '@nestjs/common';
import { DesignationsService } from '../service/designations.service';
import { CreateDesignationDto } from '../dto/create-designation.dto';
import { UpdateDesignationDto } from '../dto/update-designation.dto';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { GetDesignationsDto } from '../dto/get-designations.dto';
import { Policy } from '@app/shared/decorator/policy.decorator';
import UpdateEmployeePermissionDto from 'src/employees/dto/permission/update-employee-permission.dto';

@Controller(Routes.designations)
@UseGuards(AuthnGuard)
export class DesignationsController {
  constructor(private readonly designationsService: DesignationsService) { }

  @Post()
  @Policy(Policies.organizationDesignationCreateDesignation)
  @UseGuards(AuthzGuard)
  async create(@Body() createDesignationDto: CreateDesignationDto) {
    try {
      const createdDesignation = await this.designationsService.create(createDesignationDto);
      return {
        message: 'Designation created successfully',
        data: createdDesignation
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating desi',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.organizationDesignationViewDesignations)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getDesignationsDto: GetDesignationsDto) {
    try {
      const designations = await this.designationsService.findAll(getDesignationsDto);
      return {
        message: 'Designation fetched successfully',
        data: designations
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching designations',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.organizationDesignationViewDesignations)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const designation = await this.designationsService.findOne(id, isActive);
      return {
        message: 'Designation fetched successfully',
        data: designation
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching designation',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Put(':id')
  @Policy(Policies.organizationDesignationEditDesignation)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateDesignationDto: UpdateDesignationDto) {
    try {
      const designation = await this.designationsService.update(id, updateDesignationDto);
      return {
        message: 'Designation updated successfully',
        data: designation
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating designation', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/permissions')
  @Policy(Policies.organizationDesignationEditDesignation)
  @UseGuards(AuthzGuard)
  async updatePermissions(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateEmployeePermissionDto: UpdateEmployeePermissionDto) {
    try {
      const designation = await this.designationsService.updatePermission(id, updateEmployeePermissionDto);
      return {
        message: 'Designation updated successfully.',
        data: designation
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating designation', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put(':id/activate')
  @Policy(Policies.organizationDesignationActivateDesignation)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedDesignation = await this.designationsService.updateActivate(id, true);

      if (activatedDesignation == null) {
        throw new HttpException('Can\'t find Designation or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Designation activated successfully',
        data: activatedDesignation
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activating designation',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Delete(':id/deactivate')
  @Policy(Policies.organizationDesignationDeactivateDesignation)
  @UseGuards(AuthzGuard)
  async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedDesignation = await this.designationsService.updateActivate(id, false);

      if (deletedDesignation == null) {
        throw new HttpException('Can\'t find Designation or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Designation deactivated successfully',
        data: deletedDesignation
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating designation',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
