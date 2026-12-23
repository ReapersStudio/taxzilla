import { Injectable } from '@nestjs/common';
import { CreateDistrictDto } from '../dto/district/create-district.dto';
import { UpdateDistrictDto } from '../dto/district/update-district.dto';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { GetDistrictsDto } from '../dto/district/get-districts.dto';
import DistrictFilterOptions from '../dto/district/district-filter-options';
import { District } from '../entities/district.schema';

@Injectable()
export class DistrictsService {
  constructor(@InjectModel(Collections.optionsDistricts) private districtModel: Model<District>) { }

  async create(createDistrictDto: CreateDistrictDto): Promise<District> {
    const createdDistrict = new this.districtModel(createDistrictDto);
    return createdDistrict.save();
  }

  async findAll(getDistrictsDto: GetDistrictsDto): Promise<District[]> {
    let sort: any = {};
    sort[getDistrictsDto.sortBy] = getDistrictsDto.sortOrder;

    let query: DistrictFilterOptions = {};
    if (getDistrictsDto.isActive != undefined) query.isActive = getDistrictsDto.isActive;
    if (getDistrictsDto.state) query.state = getDistrictsDto.state;

    return this.districtModel.find(query).collation({ locale: "en" }).sort(sort).exec();
  }

  async findOne(id: Types.ObjectId, isActive: boolean): Promise<District | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.districtModel.findOne(query).select({ __v: 0 }).exec();
  }

  async update(id: Types.ObjectId, updateDistrictDto: UpdateDistrictDto): Promise<District | null> {
    return this.districtModel.findOneAndUpdate({ _id: id }, updateDistrictDto, { new: true }).select({ __v: 0 }).exec();
  }

  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<District | null> {
    const updatedDistrict = await this.districtModel.findOne({ _id: id }).select({ __v: 0 }).exec();

    if (!updatedDistrict || updatedDistrict.isActive == isActive) {
      return null;
    }
    updatedDistrict.isActive = isActive;
    await updatedDistrict.save();
    return updatedDistrict;
  }
}
