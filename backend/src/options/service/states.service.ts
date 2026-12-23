import { Injectable } from '@nestjs/common';
import { CreateStateDto } from '../dto/state/create-state.dto';
import { UpdateStateDto } from '../dto/state/update-state.dto';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { GetStatesDto } from '../dto/state/get-states.dto';
import StateFilterOptions from '../dto/state/state-filter-options';
import { State } from '../entities/state.schema';

@Injectable()
export class StatesService {
  constructor(@InjectModel(Collections.optionsStates) private stateModel: Model<State>) { }

  async create(createStateDto: CreateStateDto): Promise<State> {
    const createdState = new this.stateModel(createStateDto);
    return createdState.save();
  }

  async findAll(getStatesDto: GetStatesDto): Promise<State[]> {
    let sort: any = {};
    sort[getStatesDto.sortBy] = getStatesDto.sortOrder;

    let query: StateFilterOptions = {};
    if (getStatesDto.isActive != undefined) query.isActive = getStatesDto.isActive;
    if (getStatesDto.country) query.country = getStatesDto.country;
    return this.stateModel.find(query).collation({ locale: "en" }).sort(sort).exec();
  }

  async findOne(id: Types.ObjectId, isActive: boolean): Promise<State | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.stateModel.findOne(query).select({ __v: 0 }).exec();
  }

  async update(id: Types.ObjectId, updateStateDto: UpdateStateDto): Promise<State | null> {
    return this.stateModel.findOneAndUpdate({ _id: id }, updateStateDto, { new: true }).select({ __v: 0 }).exec();
  }
  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<State | null> {
    const updatedState = await this.stateModel.findOne({ _id: id }).select({ __v: 0 }).exec();

    if (!updatedState || updatedState.isActive == isActive) {
      return null;
    }
    updatedState.isActive = isActive;
    await updatedState.save();
    return updatedState;


  }
}
