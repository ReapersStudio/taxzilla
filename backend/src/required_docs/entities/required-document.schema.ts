import { Collections } from "@app/shared/constant";
import { Prop, Schema, SchemaFactory } from "@nestjs/mongoose";
import { isUUID } from "class-validator";
import { HydratedDocument, SchemaTypes, Types } from "mongoose";

@Schema({_id: false})
export class ReqDocsItem {
    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.optionsDocTypes, required: true })
    docType: Types.ObjectId;

    @Prop()
    note: string;

    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.documents })
    specimen: Types.ObjectId;

    @Prop()
    isMandatory: boolean;
}

export type RequiredDocumentDocument = HydratedDocument<RequiredDocument>;

@Schema({ collection: Collections.serviceRequiredDocuments, timestamps: true })
export class RequiredDocument {

    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ type: [ReqDocsItem] })
    documents: ReqDocsItem[];

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' } })
    updatedBy: string;

}

export const RequiredDocumentSchema = SchemaFactory.createForClass(RequiredDocument);