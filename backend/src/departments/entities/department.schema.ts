import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type DepartmentDocument = HydratedDocument<Department>;

@Schema({ collection: Collections.departments, timestamps: true, versionKey: false })
export class Department {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop()
  description: string;

  @Prop()
  code: string;

  @Prop({ default: 0 })
  totalEmployees: number;

  @Prop({ default: true })
  isActive: boolean;
}

export const DepartmentSchema = SchemaFactory.createForClass(Department);