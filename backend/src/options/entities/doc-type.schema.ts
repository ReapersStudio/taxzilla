import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type DocTypeDocument = HydratedDocument<DocType>;

@Schema({ collection: Collections.optionsDocTypes, timestamps: true, versionKey: false })
export class DocType {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.documents })
  specimen: Types.ObjectId;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.documents })
  docFolder: Types.ObjectId;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  updatedBy: string;

  @Prop({ default: true })
  isActive: boolean;
}

export const DocTypeSchema = SchemaFactory.createForClass(DocType);