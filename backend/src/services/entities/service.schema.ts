import { Collections } from "@app/shared/constant";
import { Prop, Schema, SchemaFactory } from "@nestjs/mongoose";
import { HydratedDocument, SchemaTypes, Types } from "mongoose";
import { Vertical } from 'src/options/entities/vertical.schema';
import { RepeatType } from "libs/shared/src/model/enum/repeat-type.enum";
import { Recurrence } from "libs/shared/src/model/schema/recurrence.schema";
import { ServiceProcess } from "./service-process.schema";
import { ServicePricing } from "./service-pricing.schema";
import { CompliantServices } from "./compliant-services.schema";
import { RecurPeriod } from "./recur-period.schema";

export type ServiceDocument = HydratedDocument<Service>;


@Schema({ collection: Collections.services, timestamps: true, versionKey: false })
export class Service {

    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true })
    name: string;

    @Prop({ type: CompliantServices })
    compliantServices: CompliantServices;

    @Prop()
    description: string;

    @Prop({ type: ServicePricing, default: new ServicePricing() })
    pricing: ServicePricing;

    @Prop({ type: ServiceProcess })
    process: ServiceProcess;

    @Prop({ type: Recurrence })
    recurAt: Recurrence;

    @Prop({ type: RecurPeriod })
    recurPeriod: RecurPeriod;

    @Prop({ default: RepeatType.once, enum: RepeatType })
    repeatType: string;

    @Prop({ type: [SchemaTypes.ObjectId], ref: Collections.passwordSites })
    sites: Types.ObjectId[];

    @Prop({ type: [ServiceProcess] })
    steps: ServiceProcess[];

    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.optionsVerticals })
    vertical: Vertical;

    @Prop()
    createdBy: string;

    @Prop({ default: true })
    isActive: boolean;

    @Prop({ default: false })
    isApproved: boolean;

}

export const ServiceSchema = SchemaFactory.createForClass(Service);

