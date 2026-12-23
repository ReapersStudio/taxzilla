import { Collections } from '@app/shared';
import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, Types } from 'mongoose';
import { CreateVerticalDto } from '../dto/vertical/create-vertical.dto';
import { UpdateVerticalDto } from '../dto/vertical/update-vertical.dto';
import { GetVerticalDto } from '../dto/vertical/get-verticals.dto';
import { Vertical } from '../entities/vertical.schema';

@Injectable()
export class VerticalsService {

  constructor(@InjectModel(Collections.optionsVerticals) private verticalModel: Model<Vertical>) { }


  /** Create a new vertical document in verticals collection.
   * 
   * @param createStateDto 
   * @returns 
   */
  async create(createStateDto: CreateVerticalDto): Promise<Vertical> {
    const createdVertical = new this.verticalModel(createStateDto);
    return createdVertical.save();
  }


  /** Find all verticals
   * 
   * @param {GetVerticalDto} getVerticalDto 
   * @returns 
   */
  async findAll(getVerticalDto: GetVerticalDto): Promise<Vertical[]> {
    let query = {};
    if (getVerticalDto.isActive != undefined) query = { isActive: getVerticalDto.isActive };

    let sort: any = {};
    sort[getVerticalDto.sortBy] = getVerticalDto.sortOrder;

    return this.verticalModel.find(query).collation({ locale: "en" }).sort(sort).exec();
  }


  async findOne(id: Types.ObjectId, isActive: boolean): Promise<Vertical | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.verticalModel.findOne(query).select({ __v: 0 }).exec();
  }


  async update(id: Types.ObjectId, updateVerticalDto: UpdateVerticalDto): Promise<Vertical | null> {
    return this.verticalModel.findOneAndUpdate({ _id: id }, updateVerticalDto, { new: true }).select({ __v: 0 }).exec();
  }


  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Vertical | null> {
    const updatedVertical = await this.verticalModel.findOne({ _id: id }).select({ __v: 0 }).exec();

    if (!updatedVertical || updatedVertical.isActive == isActive) {
      return null;
    }
    updatedVertical.isActive = isActive;
    await updatedVertical.save();
    return updatedVertical;
  }

}