import { Body, Controller, Delete, Get, HttpException, HttpStatus, Logger, Param, ParseUUIDPipe, Post, Put, Query, Req, UnauthorizedException, UseGuards } from '@nestjs/common';
import { EmployeesService } from '../service/employees.service';
import { CreateEmployeeDto } from '../dto/create-employee.dto';
import { UpdateEmployeeBasicDto } from '../dto/update-employee-basics.dto';
import { AuthzGuard, AuthnGuard, CustomRequest, ParseObjectIdPipe, Policies, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { GetEmployeesDto } from '../dto/get-employees.dto';
import { EmployeePermissionService } from '../service/employee-permission.service';
import UpdateEmployeePermissionDto from '../dto/permission/update-employee-permission.dto';
import { Policy } from '@app/shared/decorator/policy.decorator';
import { DeactivateEmployeeDto } from '../dto/deactivate-employee.dto';

@Controller(Routes.employees)
@UseGuards(AuthnGuard)
export class EmployeesController {

  constructor(
    private readonly employeesService: EmployeesService,
    private readonly employeePermissionService: EmployeePermissionService,
  ) { }


  @Post()
  @Policy(Policies.organizationEmployeeCreateEmployee)
  @UseGuards(AuthzGuard)
  async create(@Body() createEmployeeDto: CreateEmployeeDto, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const createdEmployee = await this.employeesService.create(createEmployeeDto, request.user.username);
      return {
        message: 'Employee created successfully',
        data: createdEmployee
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error creating employee', HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  @Get()
  @Policy(Policies.organizationEmployeeViewEmployees)
  @UseGuards(AuthzGuard)
  async findAll(@Query() getEmployeesDto: GetEmployeesDto) {
    try {
      const employees = await this.employeesService.findAll(getEmployeesDto);
      return {
        message: 'Employees fetched successfully',
        data: employees
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching employees', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Put('applyDesignationPermissions')
  @Policy(Policies.organizationEmployeeEditEmployeePermissions)
  @UseGuards(AuthzGuard)
  async applyDesignationPermissionsForAll(@Body('designation', ParseObjectIdPipe) designationId: Types.ObjectId) {
    try {
      if (designationId == undefined) {
        throw new HttpException('Designation id is required', HttpStatus.BAD_REQUEST)
      }
      await this.employeePermissionService.applyDesignationPermissionForAll(designationId);
      return {
        message: 'Employee permissions updated successfully.',
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating employee', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get(':id')
  @Policy(Policies.organizationEmployeeViewEmployees)
  @UseGuards(AuthzGuard)
  async findOne(@Param('id', ParseUUIDPipe) id: string, @Query('isActive') isActive: boolean) {
    try {
      const employee = await this.employeesService.findOne(id, isActive);
      return {
        message: 'Employee fetched successfully',
        data: employee
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching employee', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  @Get(':id/permissions')
  async findEmployeePermissions(@Param('id', ParseUUIDPipe) id: string, @Req() request: CustomRequest) {
    try {
      if (request.user == undefined) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }

      const employeePermissions = await this.employeePermissionService.getPermissions(id, request.user.username);
      return {
        message: 'Employee permissions fetched successfully',
        data: employeePermissions
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching employee', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
   * 
   * @param id 
   * @param updateEmployeePermissionDto 
   * @returns 
   */
  @Post(':id/permissions')
  @Policy(Policies.organizationEmployeeEditEmployeePermissions)
  @UseGuards(AuthzGuard)
  async updateEmployeePermissions(@Param('id', ParseUUIDPipe) id: string, @Body() updateEmployeePermissionDto: UpdateEmployeePermissionDto) {
    try {
      const employeePermissions = await this.employeePermissionService.updatePermission(id, updateEmployeePermissionDto);
      return {
        message: 'Employee permissions updated successfully',
        data: employeePermissions
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating employee', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Post(':id/permissions/applyDesignation')
  @Policy(Policies.organizationEmployeeEditEmployeePermissions)
  @UseGuards(AuthzGuard)
  async applyDesignationPermissions(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const employeePermissions = await this.employeePermissionService.applyDesignationPermissions(id);
      return {
        message: 'Employee permissions updated successfully.',
        data: employeePermissions
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating employee', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
   * 
   * @param id 
   * @param updateEmployeeDto 
   * @returns 
   */
  @Put(':id')
  @Policy(Policies.organizationEmployeeEditEmployee)
  @UseGuards(AuthzGuard)
  async update(@Param('id', ParseUUIDPipe) id: string, @Body() updateEmployeeDto: UpdateEmployeeBasicDto) {
    try {
      const employee = await this.employeesService.update(id, updateEmployeeDto);
      return {
        message: 'Employee updated successfully',
        data: employee
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating employee', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
 * 
 * @param id 
 * @param updateEmployeeDto 
 * @returns 
 */
  @Post(':id/migrateCROData')
  @Policy(Policies.organizationEmployeeEditEmployee)
  @UseGuards(AuthzGuard)
  async migrateCROData(@Param('id', ParseUUIDPipe) id: string, @Body('newCRO') newCRO: string, @Req() request: CustomRequest) {
    try {
      if (request.user?.username == null) {
        throw new HttpException('Unauthorized', HttpStatus.UNAUTHORIZED)
      }
      const employee = await this.employeesService.migrateCRODataOfEmployee(id, newCRO, request.user?.username);
      return {
        message: 'Employee updated successfully.',
        data: employee
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating employee', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  @Put(':id/activate')
  @Policy(Policies.organizationEmployeeActivateEmployee)
  @UseGuards(AuthzGuard)
  async activate(@Param('id', ParseUUIDPipe) id: string) {
    try {
      const activatedEmployee = await this.employeesService.activateEmployee(id);

      return {
        message: 'Employee activated successfully',
        data: activatedEmployee
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error Activating Employee',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }


  /** Deactivate an Employee.
   * 
   * @param id 
   * @returns 
   */
  @Delete(':id')
  @Policy(Policies.organizationEmployeeDeactivateEmployee)
  @UseGuards(AuthzGuard)
  async deactivateEmployee(@Param('id', ParseUUIDPipe) id: string, @Body() deactivateEmployeeDto: DeactivateEmployeeDto, @Req() request: CustomRequest) {
    try {
      if (request.user?.username == null) {
        throw new UnauthorizedException();
      }
      const deletedEmployee = await this.employeesService.deactivateEmployee(id, deactivateEmployeeDto, request.user?.username);
      return {
        message: 'Employee deactivated successfully.',
        data: deletedEmployee
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(
        error.message ?? 'Error deactivating employee.',
        HttpStatus.INTERNAL_SERVER_ERROR
      )
    }
  }
}
