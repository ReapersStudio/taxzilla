import { Prop, Schema } from "@nestjs/mongoose";
import { IsEnum, IsOptional, MaxLength } from "class-validator";
import { RecurrenceType } from "../enum/recurrence-type.enum";

@Schema({ _id: false })
export class Recurrence {

    @IsEnum(RecurrenceType)
    @Prop({ required: true, enum: RecurrenceType })
    type: string;

    @IsOptional()
    @MaxLength(64)
    @Prop()
    template?: string;

    @IsOptional()
    @Prop()
    interval?: number;

    @IsOptional()
    @Prop({ required: false })
    dayOfWeek?: number[];

    @IsOptional()
    @Prop()
    dayOfMonth?: number;

    @IsOptional()
    @Prop()
    dayOfYear?: number;

    @IsOptional()
    @Prop()
    weekOfMonth?: number;

    /** First or Second or Third month of the quarter.
     * If 1 then Jan, Apr, July, Oct,
     * If 2 then Feb, May, Aug, Nov,
     * If 3 then Mar, Jun, Sep, Dec
     * 
     */
    @IsOptional()
    @Prop()
    monthOfQuarter?: number;

    /** Month of First and Second Half Year.
     * If 1 then Jan, July
     * If 2 then Feb, Aug
     * If 3 then Mar, Sep
     * If 4 then Apr, Oct
     * If 5 then May, Nov
     * If 6 then Jun, Dec
     */
    @IsOptional()
    @Prop()
    monthOfHalfYearly?: number;

    @IsOptional()
    @Prop()
    monthOfYear?: number;

    @IsOptional()
    @Prop()
    day?: Date;

}