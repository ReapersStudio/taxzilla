import { Collections } from '@app/shared';
import { EmployeeUserPermission } from 'src/employees/entities/employee-user-permission.schema';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type DesignationDocument = HydratedDocument<Designation>;

@Schema({ collection: Collections.designations, timestamps: true, versionKey: false })
export class Designation {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ default: 0 })
  totalEmployees: number;

  @Prop({ type: EmployeeUserPermission })
  permissions: EmployeeUserPermission;

  @Prop({ default: true })
  isActive: boolean;
}

export const DesignationSchema = SchemaFactory.createForClass(Designation);