import { RecurrencePeriodType, RecurrenceForPeriod } from "@app/shared";
import { Prop, Schema } from "@nestjs/mongoose";
import { IsOptional, IsEnum } from "class-validator";

@Schema({ _id: false })
export class RecurPeriod {

    @IsOptional()
    @IsEnum(RecurrencePeriodType)
    @Prop({ enum: RecurrencePeriodType, default: RecurrencePeriodType.previous })
    type?: string;

    @IsOptional()
    @IsEnum(RecurrenceForPeriod)
    @Prop({ enum: RecurrenceForPeriod })
    period?: string;

}