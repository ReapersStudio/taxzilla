import { Injectable, Logger } from '@nestjs/common';
import { CreateBranchDto } from '../dto/create-branch.dto';
import { UpdateBranchDto } from '../dto/update-branch.dto';
import { Branch } from '../entities/branch.schema';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { GetBranchesDto } from '../dto/get-branches.dto';
import BranchFilterOptions from '../dto/branch-filter-options';
import { OnEvent } from '@nestjs/event-emitter';
import { Collections, Events } from '@app/shared';
import { EmployeeDeactivatedEventDto } from 'src/employees/dto/employee-deactivated-event.dto';
import { GetEmployeesDto } from 'src/employees/dto/get-employees.dto';
import { EmployeesService } from 'src/employees/service/employees.service';
import { Employee } from 'src/employees/entities/employee.schema';

@Injectable()
export class BranchesService {

  constructor(
    @InjectModel(Collections.branches) private branchModel: Model<Branch>,
    private readonly employeesService: EmployeesService,
  ) { }


  /**
   * 
   * @param createBranchDto 
   * @returns 
   */
  async create(createBranchDto: CreateBranchDto): Promise<Branch> {
    const createdBranch = new this.branchModel(createBranchDto);
    return await createdBranch.save();
  }


  /** Get All Branches
   * 
   * @param isActive 
   * @returns 
   */
  async findAll(getBranchesDto: GetBranchesDto): Promise<Branch[]> {
    let query: BranchFilterOptions = {};

    let sort: any = {};
    sort[getBranchesDto.sortBy] = getBranchesDto.sortOrder;

    if (getBranchesDto.isActive != undefined) query.isActive = getBranchesDto.isActive;
    if (getBranchesDto.country) query['address.country'] = getBranchesDto.country;
    if (getBranchesDto.district) query['address.district'] = getBranchesDto.district;
    if (getBranchesDto.state) query['address.state'] = getBranchesDto.state;

    return this.branchModel.find(query).collation({ locale: "en" }).sort(sort).exec();
  }

  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: Types.ObjectId, isActive: boolean): Promise<Branch | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.branchModel.findOne(query).exec();
  }


  /**
   * 
   * @param id 
   * @param updateBranchDto 
   * @returns 
   */
  async update(id: Types.ObjectId, updateBranchDto: UpdateBranchDto): Promise<Branch | null> {
    return this.branchModel.findOneAndUpdate({ _id: id }, updateBranchDto, { new: true }).exec();
  }

  /**
 * 
 * @param id 
 * @returns 
 */
  async updateTotalEmployees(id: Types.ObjectId): Promise<Branch | null> {

    let branch = await this.branchModel.findOne({ _id: id });

    if (!branch) {
      Logger.error(`Branch not found: ${id}.`);
      return null
    }

    const getEmployeesDto: GetEmployeesDto = new GetEmployeesDto();
    getEmployeesDto.branch = [branch._id.toString()];
    getEmployeesDto.isActive = true;

    const activeEmployees = await this.employeesService.findAll(getEmployeesDto)

    return this.branchModel.findOneAndUpdate({ _id: id }, {
      $set: {
        totalEmployees: activeEmployees.total
      }
    }, { new: true }).exec();

  }

  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Branch | null> {
    const updatedBranch = await this.branchModel.findOne({ _id: id }).exec();

    if (!updatedBranch || updatedBranch.isActive == isActive) {
      return null;
    }

    updatedBranch.isActive = isActive;
    return await updatedBranch.save();
  }

  @OnEvent(Events.employeeUpdatedBasicInfo)
  async handleEmployeeUpdate(payload: Employee) {
    await this.updateTotalEmployees(payload.branch);
  }

  @OnEvent(Events.employeeCreated)
  async handleEmployeeCreate(payload: Employee) {
    await this.updateTotalEmployees(payload.branch);
  }

  @OnEvent(Events.employeeActivated)
  async handleEmployeeActivate(payload: Employee) {
    await this.updateTotalEmployees(payload.branch);
  }

  @OnEvent(Events.employeeDeactivated)
  async handleEmployeeDeactivate(payload: EmployeeDeactivatedEventDto) {
    await this.updateTotalEmployees(payload.employee.branch);
  }

}
