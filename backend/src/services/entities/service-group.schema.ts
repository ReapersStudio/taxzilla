import { Collections } from "@app/shared/constant";
import { Schema, SchemaFactory } from "@nestjs/mongoose";;
import { HydratedDocument, Types, SchemaTypes } from "mongoose";
import { Prop } from "@nestjs/mongoose";
import { Vertical } from 'src/options/entities/vertical.schema';
import { EntityType } from "@app/shared/model/enum/entity-type.enum";
import { IsEnum } from "class-validator";

export type ServiceGroupDocument = HydratedDocument<ServiceGroup>;

@Schema({ collection: Collections.serviceGroups, timestamps: true, versionKey: false })
export class ServiceGroup {
    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true })
    name: string;

    @Prop({ required: true })
    description: string;

    @Prop({ default: EntityType.individual, enum: EntityType })
    @IsEnum(EntityType)
    entityType: string;

    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.optionsVerticals })
    vertical: Vertical;

    @Prop({ default: true })
    isActive: boolean;
}

export const ServiceGroupSchema = SchemaFactory.createForClass(ServiceGroup);

