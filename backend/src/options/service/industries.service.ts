import { Injectable } from '@nestjs/common';
import { CreateIndustryDto } from '../dto/industry/create-industry.dto';
import { UpdateIndustryDto } from '../dto/industry/update-industry.dto';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { GetIndustriesDto } from '../dto/industry/get-industries.dto';
import { Industry } from '../entities/industry.schema';

@Injectable()
export class IndustriesService {

  constructor(@InjectModel(Collections.optionsIndustries) private industryModel: Model<Industry>) { }


  /** Creates a new user document in mongodb.
   * 
   * @param {CreateIndustryDto} createIndustryDto - Industry basic info
   * @returns {Promise<Industry>} Industry
   */
  async create(createIndustryDto: CreateIndustryDto): Promise<Industry> {
    const createdIndustry = new this.industryModel(createIndustryDto);
    return createdIndustry.save();
  }


  /**
   * 
   * @param getIndustriesDto 
   * @returns 
   */
  async findAll(getIndustriesDto: GetIndustriesDto): Promise<Industry[]> {
    let query = {};
    let sort: any = {};
    sort[getIndustriesDto.sortBy] = getIndustriesDto.sortOrder;

    if (getIndustriesDto.isActive != undefined) query = { isActive: getIndustriesDto.isActive };
    return this.industryModel.find(query).collation({ locale: "en" }).sort(sort).exec();
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async findOne(id: Types.ObjectId, isActive: boolean): Promise<Industry | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.industryModel.findOne(query).exec();
  }


  /**
   * 
   * @param id 
   * @param updateIndustryDto 
   * @returns 
   */
  async update(id: Types.ObjectId, updateIndustryDto: UpdateIndustryDto): Promise<Industry | null> {
    return this.industryModel.findOneAndUpdate({ _id: id }, updateIndustryDto, { new: true }).exec();
  }


  /**
   * 
   * @param id 
   * @param isActive 
   * @returns 
   */
  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Industry | null> {
    const updatedIndustry = await this.industryModel.findOne({ _id: id }).exec();

    if (!updatedIndustry || updatedIndustry.isActive == isActive) {
      return null;
    }
    updatedIndustry.isActive = isActive;
    await updatedIndustry.save();
    return updatedIndustry;
  }
}

