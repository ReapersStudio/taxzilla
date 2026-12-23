import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type VendorTypeDocument = HydratedDocument<VendorType>;

@Schema({ collection: Collections.optionsVendorTypes, timestamps: true, versionKey: false })
export class VendorType {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ default: 0 })
  totalVendors: number;

  @Prop({ default: true })
  isActive: boolean;

}

export const VendorTypeSchema = SchemaFactory.createForClass(VendorType);