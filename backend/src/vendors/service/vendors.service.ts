import { HttpException, HttpStatus, Inject } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { Vendor } from '../entities/vendor.schema';
import { UserType } from '@app/shared/model/enum/user-type.enum';
import { RegistrationStatus } from '@app/shared/model/enum/registration-status.enum';
import { Collections, PaginationResponse, SortOrder } from '@app/shared';
import { CreateVendorDto } from '../dto/create-vendor.dto';
import { UpdateVendorDto } from '../dto/update-vendor.dto';
import { GetVendorsDto } from '../dto/get-vendors.dto';
import { CreateVendorForUserDto } from '../dto/create-vendor-for-user.dto';
import { EmployeesService } from 'src/employees/service/employees.service';
import { UserService } from 'src/users/service/user.service';

export class VendorsService {

  private readonly populateQuery = [
    {
      path: 'branch', select: 'name',
    },
    {
      path: 'user', populate: [
        { path: 'createdBy', select: 'name profilePicture' },
        { path: 'referredBy', select: 'name profilePicture' }
      ]
    },
    { path: 'vendorTypes', select: 'name' },
  ];

  constructor(
    @InjectModel(Collections.vendors) private readonly vendorModel: Model<Vendor>,
    @Inject(EmployeesService) private readonly employeesService: EmployeesService,
    @Inject(UserService) private readonly userService: UserService,
  ) { }


  /**
   * 
   * @param createVendorDto 
   * @param user 
   * @returns 
   */
  async create(createVendorDto: CreateVendorDto, user: string): Promise<Vendor> {

    createVendorDto.createdBy = user;
    createVendorDto.userType = UserType.vendor;

    const creatingEmployee = await this.employeesService.findOne(user, true);

    if (creatingEmployee) {
      createVendorDto.branch = creatingEmployee.branch?._id.toString();
    }

    const createdVendor = new this.vendorModel(createVendorDto);

    const createdUser = await this.userService.createUser(createVendorDto, user);
    createdVendor._id = createdUser.user._id;
    createdVendor.user = createdUser.user._id;

    await createdVendor.save();

    return await createdVendor.populate(this.populateQuery);
  }


  /**
   * 
   * @param createVendorForUserDto 
   * @param createdBy 
   * @returns 
   */
  async createVendorProfileForUser(createVendorForUserDto: CreateVendorForUserDto, createdBy: string): Promise<Vendor> {

    const user = await this.userService.findOne(createVendorForUserDto.userId, undefined);

    if (!user) {
      throw new HttpException('User not found', HttpStatus.NOT_FOUND);
    }

    if (user.isVendor) {
      throw new HttpException('User is already a vendor.', HttpStatus.BAD_REQUEST);
    }

    const creatingEmployee = await this.employeesService.findOne(createdBy, true);

    const vendor = new this.vendorModel({
      _id: createVendorForUserDto.userId,
      user: createVendorForUserDto.userId,
      createdBy: createdBy,
      vendorType: createVendorForUserDto.vendorTypes,
      branch: creatingEmployee?.branch?._id.toString(),
    });

    await vendor.save();

    await this.userService.updateUserType(createVendorForUserDto.userId, UserType.vendor, createdBy);

    return await vendor.populate(this.populateQuery);

  }


  /**
   * 
   * @param getVendorsDto 
   * @returns 
   */
  async findAll(getVendorsDto: GetVendorsDto): Promise<PaginationResponse<Vendor[]>> {
    let vendorQuery = {};
    if (getVendorsDto.isActive != undefined) vendorQuery = { isActive: getVendorsDto.isActive };

    const userMatchQuery: any = {};
    userMatchQuery.registrationStatus = { $in: [RegistrationStatus.approved, RegistrationStatus.adminCreated] };

    if (getVendorsDto.country) {
      userMatchQuery['address.country'] = { $in: getVendorsDto.country };
    }
    if (getVendorsDto.district) {
      userMatchQuery['address.district'] = { $in: getVendorsDto.district };
    }
    if (getVendorsDto.state) {
      userMatchQuery['address.state'] = { $in: getVendorsDto.state };
    }
    if (getVendorsDto.createdBy) {
      userMatchQuery.createdBy = { $in: getVendorsDto.createdBy };
    }
    if (getVendorsDto.referredBy) {
      userMatchQuery.referredBy = { $in: getVendorsDto.referredBy };
    }

    if (getVendorsDto.name) {
      userMatchQuery['$or'] = [
        { 'name.first': { $regex: getVendorsDto.name, $options: "i" } },
        { 'name.middle': { $regex: getVendorsDto.name, $options: "i" } },
        { 'name.last': { $regex: getVendorsDto.name, $options: "i" } },
      ];
    }

    let sort: any = {};
    sort[`user.${getVendorsDto.sortBy}`] = getVendorsDto.sortOrder == SortOrder.asc ? 1 : -1;

    const matchAggregationPipeline = [
      {
        $match: vendorQuery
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
          vendorTypes: 1
        }
      },
      {
        $sort: sort
      },
      {
        $skip: (getVendorsDto.page - 1) * getVendorsDto.limit
      }, {
        $limit: getVendorsDto.limit
      }
    ];

    const countAggregationPipeline = [
      ...matchAggregationPipeline,
      {
        $count: 'count'
      }
    ];

    const matchedData = await this.vendorModel.aggregate(paginatedAggregationPipeline);
    const totalCount = await this.vendorModel.aggregate(countAggregationPipeline);

    const vendors = await this.vendorModel.populate(matchedData, this.populateQuery);

    return {
      items: vendors,
      total: totalCount[0]?.count ?? 0,
      page: getVendorsDto.page,
      limit: getVendorsDto.limit,
    }
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: string, isActive: boolean): Promise<Vendor | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.vendorModel.findOne(query).populate(this.populateQuery).exec();
  }


  /**
   * 
   * @param id 
   * @param updateVendorDto 
   * @returns 
   */
  async update(id: string, updateVendorDto: UpdateVendorDto): Promise<Vendor | null> {
    return this.vendorModel.findOneAndUpdate(
      { _id: id },
      updateVendorDto,
      { new: true }
    ).populate(this.populateQuery).exec();
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: string, isActive: boolean = true): Promise<Vendor | null> {
    const vendor = await this.vendorModel.findOne({ _id: id }).exec();

    if (!vendor || vendor.isActive == isActive) {
      return null;
    }

    await this.userService.updateActivate(id, isActive);

    vendor.isActive = isActive;
    await vendor.save();

    const updatedVendor = await vendor.populate(this.populateQuery);

    return updatedVendor;
  }

}
