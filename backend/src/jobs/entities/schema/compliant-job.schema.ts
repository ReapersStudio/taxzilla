import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type CompliantJobDocument = HydratedDocument<CompliantJob>;


@Schema({ timestamps: true })
export class JobInfo {

  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.accounts, required: true })
  account: Types.ObjectId;

  @Prop({ required: true, type: SchemaTypes.ObjectId, ref: Collections.services })
  service: Types.ObjectId;

  @Prop()
  serviceFor: string;

  @Prop()
  serviceRemark: string;

  @Prop()
  startAt: Date;

  @Prop()
  dueAt: Date;

  @Prop({ default: false })
  isCreated: boolean;

  @Prop()
  error: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.jobs })
  createdJob: Types.ObjectId;

}


/** Compliant Job
 * 
 * @typedef {Object} CompliantJob
 * @property {string} _id - ID of the job
 * @property {string} name - Name of the job
 * @property {boolean} isActive - Active status of the job
 */
@Schema({ collection: Collections.compliantJobs, timestamps: true, versionKey: false })
export class CompliantJob {

  @Prop({ type: SchemaTypes.ObjectId, required: true })
  _id: Types.ObjectId;

  @Prop({ type: [JobInfo] })
  jobs: JobInfo[];

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.jobs })
  createdFrom: Types.ObjectId;

  @Prop({ default: false })
  isCompleted: boolean;

  @Prop({ type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  updatedBy: string;

  @Prop({ default: true })
  isActive: boolean;

}

export const CompliantJobSchema = SchemaFactory.createForClass(CompliantJob);