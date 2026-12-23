import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { IsEmail } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Address } from 'libs/shared/src/model/schema/address.schema';
import { ContactNumber } from 'libs/shared/src/model/schema/contact-number.schema';
import { Collections } from '@app/shared';

export type BranchDocument = HydratedDocument<Branch>;

@Schema({ collection: Collections.branches, timestamps: true, versionKey: false })
export class Branch {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ required: true })
  description: string;

  @Prop()
  @IsEmail()
  email: string;

  @Prop({ type: Address })
  address: Address;

  @Prop({ type: [ContactNumber] })
  contactNumbers: ContactNumber[];

  @Prop({ default: 0 })
  totalEmployees: number;

  @Prop({ default: true })
  isActive: boolean;
}

export const BranchSchema = SchemaFactory.createForClass(Branch);