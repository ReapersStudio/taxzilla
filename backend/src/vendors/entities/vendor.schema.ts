import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type VendorDocument = HydratedDocument<Vendor>;

@Schema({ collection: Collections.vendors, timestamps: true, versionKey: false })
export class Vendor {

  @Prop({ type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  _id: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
  branch: Types.ObjectId;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ default: true })
  isActive: boolean;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  user: string;

  @Prop({ required: true, type: [SchemaTypes.ObjectId], ref: Collections.optionsVendorTypes })
  vendorTypes: Types.ObjectId[];

}

export const VendorSchema = SchemaFactory.createForClass(Vendor);