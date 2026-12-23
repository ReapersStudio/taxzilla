import { Injectable } from '@nestjs/common';
import { Model, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { CreateReasonDto } from '../dto/create-reason.dto';
import { UpdateReasonDto } from '../dto/update-reason.dto';
import { InjectModel } from '@nestjs/mongoose';
import { GetReasonDto } from '../dto/get-reason.dto';
import { Reason } from '../entities/reason.schema';

@Injectable()
export class ReasonsService {

  constructor(@InjectModel(Collections.optionsReasons) private readonly reasonModel: Model<Reason>) { }

  async create(createReasonDto: CreateReasonDto, userId: string): Promise<Reason> {
    const createdReason = new this.reasonModel(createReasonDto);
    createdReason.createdBy = userId;

    return await createdReason.save();
  }

  async findAll(getReasonDto: GetReasonDto): Promise<Reason[]> {
    let query: any = {};
    query.isActive = true;

    if (getReasonDto.search) query.reason = { $regex: getReasonDto.search, $options: 'i' };
    if (getReasonDto.type) query.type = getReasonDto.type;

    return this.reasonModel.find(query).select({ reason: 1, type: 1 });
  }


  async findOne(id: Types.ObjectId): Promise<Reason | null> {
    return this.reasonModel.findById(id);
  }

  async update(id: Types.ObjectId, updateReasonDto: UpdateReasonDto): Promise<Reason | null> {
    return this.reasonModel.findByIdAndUpdate(id, updateReasonDto, { new: true });
  }

  async deactivate(id: Types.ObjectId): Promise<Reason | null> {
    return this.reasonModel.findByIdAndUpdate(id, { isActive: false }, { new: true });
  }
}