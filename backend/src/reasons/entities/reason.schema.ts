import { Collections } from '@app/shared';
import { ReasonType } from '@app/shared/model/enum';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type ReasonDocument = HydratedDocument<Reason>;

@Schema({ collection: Collections.optionsReasons, timestamps: true, versionKey: false })
export class Reason {
    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true })
    reason: string;

    @Prop({ required: true, enum: ReasonType })
    type: string;

    @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' } })
    createdBy: string;

    @Prop({ default: true })
    isActive: boolean;
}

export const ReasonSchema = SchemaFactory.createForClass(Reason);