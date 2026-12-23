import { Collections, PaymentStatus, Priority, Recurrence, RepeatType } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { IsEnum, isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Note } from 'libs/shared/src/model/schema/note.schema';
import { ServiceProcess } from 'src/services/entities/service-process.schema';
import { JobStatus } from 'libs/shared/src/model/enum/job-status.enum';
import { Account } from 'src/accounts/entities/account.schema';
import { DocumentStatus } from '../enum/document-status.enum';
import { JobUpdateInfo } from './job-update-info.schema';
import { JobCancelInfo } from './job-cancel-info.schema';

export type JobDocument = HydratedDocument<Job>;


/** Job
 * 
 * @typedef {Object} Job
 * @property {string} _id - ID of the job
 * @property {string} name - Name of the job
 * @property {boolean} isActive - Active status of the job
 */
@Schema({ collection: Collections.jobs, timestamps: true, versionKey: false })
export class Job {

  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.accounts })
  account: Account;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  agent: string;

  @Prop({ type: [String], validate: { validator: (v: string[]) => v.every(uuid => isUUID(uuid)), message: 'Invalid user ID.' }, ref: Collections.users })
  assignedTo: string[];

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
  branch: Types.ObjectId;

  @Prop({ type: JobCancelInfo })
  cancelInfo: JobCancelInfo; 

  @Prop({ type: Boolean })
  canRecur: boolean;

  @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.jobs })
  createdFrom: Types.ObjectId;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  cro: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.documents })
  docFolder: Types.ObjectId;

  @Prop({ enum: DocumentStatus, default: DocumentStatus.pending })
  documentStatus: string;

  @Prop({ default: Date.now })
  dueAt: Date;

  @Prop()
  dueRecurrence: Recurrence;

  @Prop({ default: false })
  isRecurred: boolean;

  @Prop({ unique: true })
  jobId: string;

  @Prop()
  name: string;

  @Prop()
  nextOccurrence: Date;

  @Prop()
  nextOccurrenceDueAt: Date;

  @Prop({ type: [Note] })
  notes: Note[];

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.jobs })
  parent: Job;

  @Prop({ enum: PaymentStatus, default: PaymentStatus.unpaid })
  paymentStatus: string;

  @Prop()
  periodRemark: string;

  @Prop({ type: ServiceProcess })
  process: ServiceProcess;

  @Prop({ type: Recurrence })
  recurrence: Recurrence;

  @Prop({ default: RepeatType.once, enum: RepeatType })
  @IsEnum(RepeatType)
  repeatType: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.services })
  service: Types.ObjectId;

  @Prop()
  serviceFor: string;

  @Prop()
  serviceRemark: string;

  @Prop({ default: JobStatus.incomplete })
  status: string;

  @Prop({ type: JobUpdateInfo })
  updateInfo: JobUpdateInfo;

  @Prop({ default: true })
  isActive: boolean;

  @Prop({ default: Date.now })
  createdAt: Date;

}

export const JobSchema = SchemaFactory.createForClass(Job);