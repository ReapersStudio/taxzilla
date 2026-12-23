import { Collections } from '@app/shared';
import { Industry } from 'src/options/entities/industry.schema';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type SubIndustryDocument = HydratedDocument<SubIndustry>;

@Schema({ collection: Collections.optionsSubIndustries, timestamps: true, versionKey: false })
export class SubIndustry {

  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.optionsIndustries })
  industry: Industry;

  @Prop({ default: true })
  isActive: boolean;
}

export const SubIndustrySchema = SchemaFactory.createForClass(SubIndustry);