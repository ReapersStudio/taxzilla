import { Inject, Injectable, Logger, forwardRef } from '@nestjs/common';
import { CreateDepartmentDto } from '../dto/create-department.dto';
import { UpdateDepartmentDto } from '../dto/update-department.dto';
import { Department } from '../entities/department.schema';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { EmployeesService } from 'src/employees/service/employees.service';
import { GetDepartmentsDto } from '../dto/get-departments.dto';
import { GetEmployeesDto } from 'src/employees/dto/get-employees.dto';
import { CacheKeys, Collections, Events } from '@app/shared';
import { OnEvent } from '@nestjs/event-emitter';
import { EmployeeDeactivatedEventDto } from 'src/employees/dto/employee-deactivated-event.dto';
import { Cache, CACHE_MANAGER } from '@nestjs/cache-manager';
import { Employee } from 'src/employees/entities/employee.schema';

@Injectable()
export class DepartmentsService {

  constructor(
    @InjectModel(Collections.departments) private readonly departmentModel: Model<Department>,
    @Inject(forwardRef(() => EmployeesService)) private readonly employeesService: EmployeesService,
    @Inject(CACHE_MANAGER) private readonly cacheManager: Cache,
  ) { }


  /**
   * 
   * @param createDepartmentDto 
   * @returns 
   */
  async create(createDepartmentDto: CreateDepartmentDto): Promise<Department> {
    const createdDepartment = new this.departmentModel(createDepartmentDto);
    await createdDepartment.save();

    await this.deleteCache();

    return createdDepartment;
  }


  /**
   * 
   * @param isActive 
   * @returns 
   */
  async findAll(getDepartmentsDto: GetDepartmentsDto): Promise<Department[]> {
    let cacheKey = CacheKeys.allDepartments;

    let query = {};
    if (getDepartmentsDto.isActive != undefined) {
      query = { isActive: getDepartmentsDto.isActive };
      cacheKey = getDepartmentsDto.isActive ? CacheKeys.activeDepartments : CacheKeys.inactiveDepartments;
    };

    let sort: any = {};
    sort[getDepartmentsDto.sortBy] = getDepartmentsDto.sortOrder;

    const departments = await this.cacheManager.get<Department[]>(cacheKey);

    if (!departments) {
      const departments = await this.departmentModel.find(query).collation({ locale: "en" }).sort(sort).exec();
      await this.cacheManager.set(cacheKey, departments);
      return departments;
    }

    return departments;
  }

  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: Types.ObjectId, isActive: boolean): Promise<Department | null> {
    let query: any = {
      _id: id
    };

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.departmentModel.findOne(query).exec();
  }

  /**
   * 
   * @param id 
   * @param updateDepartmentDto 
   * @returns 
   */
  async update(id: Types.ObjectId, updateDepartmentDto: UpdateDepartmentDto): Promise<Department | null> {
    const department = await this.departmentModel.findOneAndUpdate({ _id: id }, updateDepartmentDto, { new: true }).exec();

    await this.deleteCache();

    return department;
  }


  /**
   * 
   * @param id 
   * @returns 
   */
  async updateTotalEmployees(id: Types.ObjectId): Promise<Department | null> {

    let department = await this.departmentModel.findOne({ _id: id });

    if (!department) {
      Logger.error(`Department not found: ${id}.`);
      return null
    }

    const getEmployeesDto: GetEmployeesDto = new GetEmployeesDto();
    getEmployeesDto.department = [department._id.toString()];
    getEmployeesDto.isActive = true;

    const activeEmployees = await this.employeesService.findAll(getEmployeesDto)

    await this.deleteCache();

    return await this.departmentModel.findOneAndUpdate({ _id: id }, {
      $set: {
        totalEmployees: activeEmployees.total
      }
    }, { new: true }).exec();

  }

  /**
   * 
   * @param id 
   * @returns 
   */
  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Department | null> {
    const updatedDepartment = await this.departmentModel.findOne({ _id: id }).exec();

    if (!updatedDepartment || updatedDepartment.isActive == isActive) {
      return null;
    }
    updatedDepartment.isActive = isActive;
    await updatedDepartment.save();
    await this.deleteCache();

    return updatedDepartment;

  }

  async deleteCache() {
    await this.cacheManager.store.mdel(CacheKeys.allDepartments, CacheKeys.activeDepartments, CacheKeys.inactiveDepartments);
  }

  @OnEvent(Events.employeeUpdatedBasicInfo)
  async handleEmployeeUpdate(payload: Employee) {
    await this.updateTotalEmployees(payload.department);
  }

  @OnEvent(Events.employeeCreated)
  async handleEmployeeCreate(payload: Employee) {
    await this.updateTotalEmployees(payload.department);
  }

  @OnEvent(Events.employeeActivated)
  async handleEmployeeActivate(payload: Employee) {
    await this.updateTotalEmployees(payload.department);
  }

  @OnEvent(Events.employeeDeactivated)
  async handleEmployeeDeactivate(payload: EmployeeDeactivatedEventDto) {
    await this.updateTotalEmployees(payload.employee.department);
  }

}
