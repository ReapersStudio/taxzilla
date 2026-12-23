import { Prop, Schema } from "@nestjs/mongoose";
import { Transform } from "class-transformer";
import { IsDate, isISO8601, IsNotEmpty } from "class-validator";

@Schema({ _id: false })
export class WorkPeriod {

    @IsNotEmpty()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new Error(`Property "startAt" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    @Prop({ required: true, default: Date.now })
    startAt: Date;

    @IsNotEmpty()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new Error(`Property "endAt" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    @Prop({ required: true, default: Date.now })
    endAt: Date;

}