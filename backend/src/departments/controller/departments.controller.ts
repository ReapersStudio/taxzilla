import { Controller, Get, Post, Body, Param, Delete, Query, Put, HttpStatus, HttpException, UseGuards, Logger } from '@nestjs/common';
import { DepartmentsService } from '../service/departments.service';
import { CreateDepartmentDto } from '../dto/create-department.dto';
import { UpdateDepartmentDto } from '../dto/update-department.dto';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { GetDepartmentsDto } from '../dto/get-departments.dto';
import { Policy } from '@app/shared/decorator/policy.decorator';

@Controller(Routes.departments)
@UseGuards(AuthnGuard)
export class DepartmentsController {

  constructor(private readonly departmentsService: DepartmentsService) { }

  @Post()
  @Policy(Policies.organizationDepartmentCreateDepartment)
  @UseGuards(AuthzGuard)
  async create(@Body() createDepartmentDto: CreateDepartmentDto) {
    try {
      const createdDepartment = await this.departmentsService.create(createDepartmentDto);
      return {
        message: 'Department created successfully',
        data: createdDepartment
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating Departments',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Get()
  @Policy(Policies.organizationDepartmentViewDepartments)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getDepartmentsDto: GetDepartmentsDto) {
    try {
      const departments = await this.departmentsService.findAll(getDepartmentsDto);
      return {
        message: 'Departments fetched successfully',
        data: departments
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching Deparments',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get(':id')
  @Policy(Policies.organizationDepartmentViewDepartments)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const department = await this.departmentsService.findOne(id, isActive);
      return {
        message: 'Department fetched successfully',
        data: department
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error fetching department',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }

  @Put(':id')
  @Policy(Policies.organizationDepartmentEditDepartment)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateDepartmentDto: UpdateDepartmentDto) {
    try {
      const department = await this.departmentsService.update(id, updateDepartmentDto);
      return {
        message: 'Department updated successfully',
        data: department
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating department', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Put(':id/totalEmployees')
  @Policy(Policies.organizationDepartmentEditDepartment)
  @UseGuards(AuthzGuard)
  async updateTotalEmployees(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const updatedDepartment = await this.departmentsService.updateTotalEmployees(id);
      return {
        message: 'Department updated successfully',
        data: updatedDepartment
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error updating department',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Put(':id/activate')
  @Policy(Policies.organizationDepartmentActivateDepartment)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedDepartment = await this.departmentsService.updateActivate(id, true);

      if (activatedDepartment == null) {
        throw new HttpException('Can\'t find Department or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Department activated successfully',
        data: activatedDepartment
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error activate department',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }



  @Delete(':id/deactivate')
  @Policy(Policies.organizationDepartmentDeactivateDepartment)
  @UseGuards(AuthzGuard)
  async remove(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deletedDepartment = await this.departmentsService.updateActivate(id, false);

      if (deletedDepartment == null) {
        throw new HttpException('Can\'t find Department or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Department deactivated successfully',
        data: deletedDepartment
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating department',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
