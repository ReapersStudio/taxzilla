import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type PasswordSiteDocument = HydratedDocument<PasswordSite>;

@Schema({ collection: Collections.passwordSites, timestamps: true })
export class PasswordSite {
    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    createdBy: string;

    @Prop()
    expiresInDays: number;

    @Prop()
    favIcon: string;

    @Prop({ default: true })
    isActive: boolean;

    @Prop({ required: true })
    title: string;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    updatedBy: string;

    @Prop()
    url: string;
}

export const PasswordSiteSchema = SchemaFactory.createForClass(PasswordSite);