import { Collections } from "@app/shared";
import { Price } from "@app/shared/model/schema/price.schema";
import { Prop, Schema } from "@nestjs/mongoose";
import { isUUID } from "class-validator";

@Schema({ _id: false })
export class ServicePricing {

    @Prop({ type: [Price] })
    fees: Price[];

    @Prop({ type: Price })
    totalAmount: Price;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    updatedBy: string;

    @Prop()
    updatedOn: Date;

}