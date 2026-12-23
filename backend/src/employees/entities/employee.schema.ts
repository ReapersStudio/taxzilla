import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { IsEmail, isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Branch } from 'src/branches/entities/branch.schema';
import { Collections } from '@app/shared';
import { Department } from 'src/departments/entities/department.schema';
import { Designation } from 'src/designations/entities/designation.schema';

export type EmployeeDocument = HydratedDocument<Employee>;

@Schema({ collection: Collections.employees, timestamps: true, versionKey: false })
export class Employee {

  @Prop({ type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  _id: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
  branch: Types.ObjectId;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.departments })
  department: Types.ObjectId;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.designations })
  designation: Types.ObjectId;

  @Prop()
  dob: Date;

  @Prop({
    index: {
      unique: true,
      partialFilterExpression: {
        employeeId: { $exists: true }
      }
    }
  })
  employeeId: string;

  @Prop()
  fatherName: string;

  @Prop({ default: true })
  isActive: boolean;

  @Prop()
  joinedOn: Date;

  @Prop()
  pan: string;

  @Prop()
  @IsEmail()
  personalEmail: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  reportingTo: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  user: string;
}

export const EmployeeSchema = SchemaFactory.createForClass(Employee);