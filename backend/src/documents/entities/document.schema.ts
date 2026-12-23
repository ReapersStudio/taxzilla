import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { DocumentSecurity, DocumentType, FileType } from '@app/shared/model/enum';
import { DocumentOf } from './document-of.schema';
import { Review } from './review.schema';
import { isUUID } from 'class-validator';

export type DocumentModelDocument = HydratedDocument<DocumentModel>;

/** Schema for Document model of the documents manager like google drive.
 * 
 */
@Schema({ collection: Collections.documents, timestamps: true, versionKey: false })
export class DocumentModel {

  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.accounts })
  account: Types.ObjectId;

  @Prop()
  description: string;

  @Prop({ type: DocumentOf })
  docOf: DocumentOf;

  @Prop({ required: true, enum: DocumentType })
  docType: string;

  @Prop()
  fileName: string;

  @Prop()
  fileSize: number;

  @Prop({ enum: FileType })
  fileType: string;

  @Prop()
  name: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.documents, default: null })
  parent?: Types.ObjectId;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.optionsDocTypes })
  reqDocType: Types.ObjectId;

  @Prop({ type: Review })
  review: Review;

  @Prop()
  s3Bucket: string;

  @Prop()
  s3Key: string;

  @Prop()
  s3Url: string;

  @Prop({ required: true, enum: DocumentSecurity, default: DocumentSecurity.private })
  security: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ default: true })
  isActive: boolean;

}

export const DocumentSchema = SchemaFactory.createForClass(DocumentModel);