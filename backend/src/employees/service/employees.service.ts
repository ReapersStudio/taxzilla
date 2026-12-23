import { BadRequestException, HttpException, HttpStatus, Inject, Injectable, Logger, forwardRef } from '@nestjs/common';
import { CreateEmployeeDto } from '../dto/create-employee.dto';
import { UpdateEmployeeBasicDto } from '../dto/update-employee-basics.dto';
import { Employee } from '../entities/employee.schema';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { GetEmployeesDto } from '../dto/get-employees.dto';
import { UserType } from '@app/shared/model/enum/user-type.enum';
import { Collections, Events, PaginationResponse, SortOrder } from '@app/shared';
import { UserService } from 'src/users/service/user.service';
import { CreateUserDto } from 'src/users/dto/create-user.dto';
import { RegistrationStatus } from '@app/shared/model/enum/registration-status.enum';
import { EmployeePermissionService } from './employee-permission.service';
import { EventEmitter2, OnEvent } from '@nestjs/event-emitter';
import { MigrateCROEvent } from '@app/shared/model/schema/events/migrate-cro.schema';
import { DeactivateEmployeeDto } from '../dto/deactivate-employee.dto';
import { EmployeeDeactivatedEventDto } from '../dto/employee-deactivated-event.dto';
import { ConfigsService } from 'src/configs/service/configs.service';

@Injectable()
export class EmployeesService {

  private readonly populateQuery = [
    {
      path: 'user', populate: [
        { path: 'createdBy', select: 'name profilePicture' },
        { path: 'referredBy', select: 'name profilePicture' }
      ]
    },
    { path: 'branch', select: 'name' },
    { path: 'designation', select: 'name' },
    { path: 'department', select: 'name' }
  ];

  constructor(
    @InjectModel(Collections.employees) private readonly employeeModel: Model<Employee>,
    @InjectModel(Collections.eventsMigrateCRO) private readonly migrateCROEventModel: Model<MigrateCROEvent>,
    @Inject(forwardRef(() => ConfigsService)) private readonly configsService: ConfigsService,
    @Inject(forwardRef(() => EmployeePermissionService)) private readonly employeePermissionService: EmployeePermissionService,
    @Inject(forwardRef(() => UserService)) private readonly userService: UserService,
    private readonly eventEmitter: EventEmitter2,
  ) { }


  /**
   * 
   * @param createEmployeeDto 
   * @returns 
   */
  async create(createEmployeeDto: CreateEmployeeDto, createdBy: string): Promise<Employee> {

    const createUserDto: CreateUserDto = new CreateUserDto();

    createUserDto.address = createEmployeeDto.address;
    createUserDto.contactNumber = createEmployeeDto.contactNumber;
    createUserDto.email = createEmployeeDto.email;
    createUserDto.gender = createEmployeeDto.gender;
    createUserDto.name = createEmployeeDto.name;
    createUserDto.userType = UserType.employee;
    createUserDto.password = createEmployeeDto.password;

    try {
      const createdUser = await this.userService.createUser(createUserDto, createdBy);
      const createdEmployee = await this.createEmployee(createEmployeeDto, createdUser.user._id);
      return createdEmployee;
    } catch (error) {
      Logger.error(error);
      throw error;
    }
  }


  /**
   * 
   * @param createEmployeeDto 
   * @param userId 
   * @returns 
   */
  async createEmployee(createEmployeeDto: CreateEmployeeDto, userId: string): Promise<Employee> {
    try {
      const createdEmployee = new this.employeeModel(createEmployeeDto);
      createdEmployee._id = userId;
      createdEmployee.user = userId;

      await createdEmployee.save();

      // TODO: Move to event based.
      await this.employeePermissionService.create(userId);

      this.eventEmitter.emit(Events.employeeCreated, createdEmployee);

      return createdEmployee;
    } catch (error) {

      Logger.error(error);

      if (error?.errorResponse?.code == 11000) {
        throw new HttpException('Duplicate data error. Contact admin for furthur info.', HttpStatus.BAD_REQUEST);
      }

      throw error;
    }
  }


  /**
   * 
   * @param getEmployeesDto 
   * @returns 
   */
  async findAll(getEmployeesDto: GetEmployeesDto): Promise<PaginationResponse<Employee[]>> {
    const employeeQuery: any = {};
    if (getEmployeesDto.isActive != undefined) employeeQuery.isActive = { $eq: getEmployeesDto.isActive };

    if (getEmployeesDto.department) {
      employeeQuery.department = { $in: getEmployeesDto.department.map(id => new Types.ObjectId(id)) };
    }
    if (getEmployeesDto.designation) {
      employeeQuery.designation = { $in: getEmployeesDto.designation.map(id => new Types.ObjectId(id)) };
    }
    if (getEmployeesDto.branch) {
      employeeQuery.branch = { $in: getEmployeesDto.branch.map(id => new Types.ObjectId(id)) };
    }

    if (getEmployeesDto.roles) {
      const designations = await this.configsService.getRoleConfigs(getEmployeesDto.roles);
      if (!designations) {
        throw new BadRequestException('Invalid roles provided.');
      }
      employeeQuery.designation = { $in: designations };
    }



    const userMatchQuery: any = {};
    userMatchQuery.registrationStatus = { $in: [RegistrationStatus.approved, RegistrationStatus.adminCreated] };

    if (getEmployeesDto.country) {
      userMatchQuery['address.country'] = { $in: getEmployeesDto.country };
    }
    if (getEmployeesDto.district) {
      userMatchQuery['address.district'] = { $in: getEmployeesDto.district };
    }
    if (getEmployeesDto.state) {
      userMatchQuery['address.state'] = { $in: getEmployeesDto.state };
    }
    if (getEmployeesDto.createdBy) {
      userMatchQuery.createdBy = { $in: getEmployeesDto.createdBy };
    }
    if (getEmployeesDto.referredBy) {
      userMatchQuery.referredBy = { $in: getEmployeesDto.referredBy };
    }
    if (getEmployeesDto.name) {
      userMatchQuery['$or'] = [
        { 'name.first': { $regex: getEmployeesDto.name, $options: "i" } },
        { 'name.middle': { $regex: getEmployeesDto.name, $options: "i" } },
        { 'name.last': { $regex: getEmployeesDto.name, $options: "i" } },
      ];
    }


    let sort: any = {};
    sort[`user.${getEmployeesDto.sortBy}`] = getEmployeesDto.sortOrder == SortOrder.asc ? 1 : -1;

    const matchAggregationPipeline = [
      {
        $match: employeeQuery
      },
      {
        $lookup: {
          from: Collections.users,
          localField: 'user',
          foreignField: '_id',
          pipeline: [
            { $match: userMatchQuery },
          ],
          as: 'userDetail',
        }
      },
      {
        $addFields: {
          isMatched: {
            $cond: {
              if: { $eq: [{ $size: '$userDetail' }, 0] },
              then: false,
              else: true
            }
          }
        }
      },
      {
        $match: {
          isMatched: true
        }
      }
    ];

    const paginatedAggregationPipeline = [

      ...matchAggregationPipeline,
      {
        $project: {
          user: { $arrayElemAt: ["$userDetail", 0] },
          isActive: 1,
        }
      },
      {
        $sort: sort
      },
      {
        $skip: (getEmployeesDto.page - 1) * getEmployeesDto.limit
      },
      {
        $limit: getEmployeesDto.limit
      }
    ];

    const countAggregationPipeline = [
      ...matchAggregationPipeline,
      {
        $count: 'count'
      }
    ];

    const matchedData = await this.employeeModel.aggregate(paginatedAggregationPipeline);
    const totalCount = await this.employeeModel.aggregate(countAggregationPipeline);

    const employees = await this.employeeModel.populate(matchedData, [
      { path: 'user.createdBy', select: 'name profilePicture' },
      { path: 'user.referredBy', select: 'name profilePicture' }
    ]);

    return {
      items: employees,
      total: totalCount[0]?.count ?? 0,
      page: getEmployeesDto.page,
      limit: getEmployeesDto.limit,
    }

  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: string, isActive?: boolean): Promise<Employee | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.employeeModel.findOne(query).populate(this.populateQuery).exec();
  }


  /**
   * 
   * @param id 
   * @param updateEmployeeDto 
   * @returns 
   */
  async update(id: string, updateEmployeeDto: UpdateEmployeeBasicDto): Promise<Employee | null> {

    const employee = await this.employeeModel.findOne({ _id: id }).exec();

    if (!employee) {
      return null;
    }


    if (updateEmployeeDto.employeeId && employee.employeeId != updateEmployeeDto.employeeId) {
      const existingEmployId = await this.employeeModel.findOne({ employeeId: updateEmployeeDto.employeeId })
      if (existingEmployId) {
        throw new HttpException("Employee ID already exists. Please choose a different ID.", HttpStatus.BAD_REQUEST)
      }
    }

    employee.set(updateEmployeeDto);
    await employee.save();

    this.eventEmitter.emit(Events.employeeUpdatedBasicInfo, employee);

    return await employee.populate(this.populateQuery);
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async activateEmployee(id: string): Promise<Employee> {

    const employee = await this.employeeModel.findOne({ _id: id }).exec();

    if (!employee || employee.isActive) {
      throw new HttpException('Employee not found or already activated.', HttpStatus.BAD_REQUEST);
    }

    employee.isActive = true;

    await this.userService.updateActivate(id, true);

    await employee.save();

    const populatedEmployee = await employee.populate(this.populateQuery);

    this.eventEmitter.emit(
      Events.employeeActivated,
      employee
    );

    return populatedEmployee;
  }


  async deactivateEmployee(id: string, deactivateEmployeeDto: DeactivateEmployeeDto, by: string): Promise<Employee> {

    if (id == deactivateEmployeeDto.migrateTo) {
      throw new BadRequestException('Cannot migrate to same employee');
    }

    if (id == by) {
      throw new BadRequestException('Cannot deactivate yourself');
    }

    const employee = await this.employeeModel.findById(id).exec();

    if (!employee || !employee.isActive) {
      throw new BadRequestException('Employee not found or already deactivated.');
    }

    employee.isActive = false;

    await this.userService.updateActivate(id, false);

    await employee.save();

    const populatedEmployee = await employee.populate(this.populateQuery);

    const employeeDeactivatedEventDto: EmployeeDeactivatedEventDto = new EmployeeDeactivatedEventDto();
    employeeDeactivatedEventDto.employee = populatedEmployee;
    employeeDeactivatedEventDto.migrateTo = deactivateEmployeeDto.migrateTo;
    employeeDeactivatedEventDto.migratedBy = by;

    this.eventEmitter.emit(
      Events.employeeDeactivated,
      employeeDeactivatedEventDto
    );

    return populatedEmployee;
  }


  async migrateCRODataOfEmployee(oldCRO: string, newCRO: string, migratedBy: string) {

    if (oldCRO == newCRO) {
      throw new HttpException('Cannot migrate to same employee', HttpStatus.BAD_REQUEST);
    }

    const currentEmployee = await this.employeeModel.findOne({ _id: oldCRO }).exec();

    if (!currentEmployee) {
      throw new HttpException('Employee not found', HttpStatus.NOT_FOUND);
    }

    const newCROEmployee = await this.employeeModel.findOne({ _id: newCRO, isActive: true }).exec();

    if (!newCROEmployee) {
      throw new HttpException('New CRO not found', HttpStatus.NOT_FOUND);
    }

    const migrateCroEvent = new this.migrateCROEventModel({
      data: {
        newCRO: newCRO,
        oldCRO: oldCRO
      },
      migratedBy: migratedBy,
    });

    await migrateCroEvent.save();

    this.eventEmitter.emit(Events.employeeCROMigration, migrateCroEvent);

  }

  @OnEvent(Events.employeeDeactivated)
  async handleEmployeeDeactivation(payload: EmployeeDeactivatedEventDto) {
    if (payload.migrateTo) {
      this.migrateCRODataOfEmployee(payload.employee._id, payload.migrateTo, payload.migratedBy);
    }
  }

}