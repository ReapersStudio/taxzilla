import { Prop, Schema } from "@nestjs/mongoose";
import { IsNotEmpty, IsOptional } from "class-validator";

@Schema({ _id: false })
export class Price {

    @IsNotEmpty()
    @Prop({ required: true })
    name: string;

    // TODO: Set currency as enum.
    @IsNotEmpty()
    @Prop({ required: true })
    currency: string;

    @IsNotEmpty()
    @Prop({ required: true })
    originalAmount: number;

    @IsNotEmpty()
    @Prop()
    currentAmount: number;

    @IsOptional()
    @Prop()
    discountName: string;

    @IsOptional()
    @Prop()
    gst: number;

    @IsOptional()
    @Prop()
    gstCode: string;

    @IsOptional()
    @Prop()
    isGstIncluded: boolean;

}