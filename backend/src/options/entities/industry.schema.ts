import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type IndustryDocument = HydratedDocument<Industry>;

/** Industry
 * 
 * @typedef {Object} Industry
 * @property {string} _id - ID of the industry
 * @property {string} name - Name of the industry
 * @property {boolean} isActive - Active status of the industry
 */
@Schema({ collection: Collections.optionsIndustries, timestamps: true, versionKey: false })
export class Industry {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ default: true })
  isActive: boolean;
}

export const IndustrySchema = SchemaFactory.createForClass(Industry);