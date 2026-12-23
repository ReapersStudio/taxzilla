import { Schema, SchemaFactory, } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { Prop } from '@nestjs/mongoose';
import { SchemaTypes, Types } from 'mongoose';
import { HydratedDocument } from 'mongoose';

export type VerticalDocument = HydratedDocument<Vertical>;

@Schema({ collection: Collections.optionsVerticals, timestamps: true, versionKey: false })
export class Vertical {
    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true })
    name: string;

    @Prop()
    description: string;

    @Prop({ default: true })
    isActive: boolean;
}

export const VerticalSchema = SchemaFactory.createForClass(Vertical);