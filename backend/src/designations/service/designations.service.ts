import { Inject, Injectable, Logger } from '@nestjs/common';
import { CreateDesignationDto } from '../dto/create-designation.dto';
import { UpdateDesignationDto } from '../dto/update-designation.dto';
import { InjectModel } from '@nestjs/mongoose';
import { Designation } from '../entities/designation.schema';
import { Model, Types } from 'mongoose';
import { EmployeesService } from 'src/employees/service/employees.service';
import { GetDesignationsDto } from '../dto/get-designations.dto';
import { GetEmployeesDto } from 'src/employees/dto/get-employees.dto';
import { Collections, Events } from '@app/shared';
import { OnEvent } from '@nestjs/event-emitter';
import UpdateEmployeePermissionDto from 'src/employees/dto/permission/update-employee-permission.dto';
import { defaultUserPermissions } from 'src/employees/service/employee-permission.service';
import { EmployeeDeactivatedEventDto } from 'src/employees/dto/employee-deactivated-event.dto';
import { Employee } from 'src/employees/entities/employee.schema';

@Injectable()
export class DesignationsService {
  constructor(
    @InjectModel(Collections.designations) private readonly designationModel: Model<Designation>,
    @Inject(EmployeesService) private readonly employeesService: EmployeesService
  ) { }


  async create(createDesignationDto: CreateDesignationDto): Promise<Designation> {
    const createdDesignation = new this.designationModel(createDesignationDto);
    createdDesignation.permissions = defaultUserPermissions();
    return await createdDesignation.save();
  }

  async findAll(getDesignationsDto: GetDesignationsDto): Promise<Designation[]> {
    let sort: any = {};
    sort[getDesignationsDto.sortBy] = getDesignationsDto.sortOrder;

    let query = {};
    if (getDesignationsDto.isActive != undefined) query = { isActive: getDesignationsDto.isActive };
    return this.designationModel.find(query).collation({ locale: "en" }).sort(sort).select({ permissions: 0 }).exec();
  }


  async findOne(id: Types.ObjectId, isActive: boolean): Promise<Designation | null> {
    let query: any = {};
    query._id = id;
    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.designationModel.findOne(query).exec();
  }


  async update(id: Types.ObjectId, updateDesignationDto: UpdateDesignationDto): Promise<Designation | null> {
    return this.designationModel.findOneAndUpdate({ _id: id }, updateDesignationDto, { new: true }).exec();
  }


  async updatePermission(id: Types.ObjectId, updateEmployeePermissionDto: UpdateEmployeePermissionDto): Promise<Designation | null> {
    let updateQuery: any = {};

    let updatingPermission = 'permissions.' + updateEmployeePermissionDto.permission;

    updateQuery[updatingPermission] = updateEmployeePermissionDto.isEnabled;

    return this.designationModel.findOneAndUpdate({ _id: id }, {
      $set: updateQuery
    }, { new: true }).exec();
  }


  async updateTotalEmployees(id: Types.ObjectId): Promise<Designation | null> {
    let designation = await this.designationModel.findOne({ _id: id });
    if (!designation) {
      Logger.error(`Designation not found: ${id}`);
      return null
    }

    const getEmployeesDto: GetEmployeesDto = new GetEmployeesDto();
    getEmployeesDto.designation = [designation._id.toString()];
    getEmployeesDto.isActive = true;

    const activeEmployees = await this.employeesService.findAll(getEmployeesDto)
    return this.designationModel.findOneAndUpdate({ _id: id }, {
      $set: {
        totalEmployees: activeEmployees.total
      }
    }, { new: true }).exec();
  }



  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Designation | null> {
    const updatedDesignation = await this.designationModel.findOne({ _id: id }).select({ __v: 0 }).exec();

    if (!updatedDesignation || updatedDesignation.isActive == isActive) {
      return null;
    }
    updatedDesignation.isActive = isActive;
    await updatedDesignation.save();
    return updatedDesignation;
  }

  @OnEvent(Events.employeeUpdatedBasicInfo)
  async handleEmployeeUpdate(payload: Employee) {
    await this.updateTotalEmployees(payload.designation);
  }

  @OnEvent(Events.employeeCreated)
  async handleEmployeeCreate(payload: Employee) {
    await this.updateTotalEmployees(payload.designation);
  }

  @OnEvent(Events.employeeActivated)
  async handleEmployeeActivate(payload: Employee) {
    await this.updateTotalEmployees(payload.designation);
  }

  @OnEvent(Events.employeeDeactivated)
  async handleEmployeeDeactivate(payload: EmployeeDeactivatedEventDto) {
    await this.updateTotalEmployees(payload.employee.designation);
  }

}
