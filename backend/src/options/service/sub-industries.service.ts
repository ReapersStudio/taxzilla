import { Injectable } from '@nestjs/common';
import { CreateSubIndustryDto } from '../dto/sub-industry/create-sub-industry.dto';
import { UpdateSubIndustryDto } from '../dto/sub-industry/update-sub-industry.dto';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { GetSubIndustriesDto } from '../dto/sub-industry/get-sub-industries.dto';
import SubIndsutryFilterOptions from '../dto/sub-industry/sub-industry-filter-options';
import { SubIndustry } from '../entities/sub-industry.schema';

@Injectable()
export class SubIndustriesService {

  constructor(@InjectModel(Collections.optionsSubIndustries) private subIndustryModel: Model<SubIndustry>) { }


  async create(createSubIndustryDto: CreateSubIndustryDto): Promise<SubIndustry> {
    const createdSubIndustry = new this.subIndustryModel(createSubIndustryDto);
    return createdSubIndustry.save();
  }


  async findAll(getSubIndustriesDto: GetSubIndustriesDto): Promise<SubIndustry[]> {
    let query: SubIndsutryFilterOptions = {};
    if (getSubIndustriesDto.isActive != undefined) query.isActive = getSubIndustriesDto.isActive;
    if (getSubIndustriesDto.industry) query.industry = getSubIndustriesDto.industry;

    let sort: any = {};
    sort[getSubIndustriesDto.sortBy] = getSubIndustriesDto.sortOrder;

    return this.subIndustryModel.find(query).collation({ locale: "en" }).sort(sort).populate([
      { path: 'industry', select: 'name' }
    ]).exec();
  }


  async findOne(id: Types.ObjectId, isActive: boolean): Promise<SubIndustry | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.subIndustryModel.findOne(query).select({ __v: 0 }).populate([
      { path: 'industry', select: 'name' }
    ]).exec();
  }


  async update(id: Types.ObjectId, updateSubIndustryDto: UpdateSubIndustryDto): Promise<SubIndustry | null> {
    return this.subIndustryModel.findOneAndUpdate({ _id: id }, updateSubIndustryDto, { new: true }).select({ __v: 0 }).exec();
  }


  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<SubIndustry | null> {
    const updatedSubIndustry = await this.subIndustryModel.findOne({ _id: id }).select({ __v: 0 }).exec();

    if (!updatedSubIndustry || updatedSubIndustry.isActive == isActive) {
      return null;
    }
    updatedSubIndustry.isActive = isActive;
    await updatedSubIndustry.save();
    return updatedSubIndustry;


  }

}
