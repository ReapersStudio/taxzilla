import { Collections } from '@app/shared';
import { Injectable } from '@nestjs/common';
import { InjectModel } from '@nestjs/mongoose';
import { Model, PipelineStage } from 'mongoose';
import { Job } from '../entities/schema/job.schema';

@Injectable()
export class JobsRepository {

  constructor(
    @InjectModel(Collections.jobs) private readonly jobModel: Model<Job>,
  ) { }

  aggregate<T = any>(pipeline: PipelineStage[]): Promise<T[]> {
    return this.jobModel.aggregate<T>(pipeline).exec();
  }

}
