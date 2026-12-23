import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument } from 'mongoose';
import { JobStatusConfig } from 'src/jobs/entities/schema/job-status.schema';
import { DesignationRoleConfig } from './role-config.schema';

export type ConfigDocument = HydratedDocument<Config>;

@Schema({ collection: Collections.configs, timestamps: true, versionKey: false })
export class Config {

  @Prop({ default: "ENQ-" })
  enquiriesPrefix: string;

  @Prop({ default: "JOB-" })
  jobsPrefix: string;

  @Prop()
  quoteOfTheDay: string;

  @Prop({ type: DesignationRoleConfig })
  roles: DesignationRoleConfig;

  @Prop({ default: "TASK-" })
  tasksPrefix: string;

  @Prop({ type: [JobStatusConfig] })
  tasksStatus: JobStatusConfig[];

}

export const ConfigSchema = SchemaFactory.createForClass(Config);