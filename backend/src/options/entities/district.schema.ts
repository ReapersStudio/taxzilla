import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type DistrictDocument = HydratedDocument<District>;

@Schema({ collection: Collections.optionsDistricts, timestamps: true, versionKey: false })
export class District {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ required: true })
  state: string;

  @Prop({ default: true })
  isActive: boolean;
}

export const DistrictSchema = SchemaFactory.createForClass(District);