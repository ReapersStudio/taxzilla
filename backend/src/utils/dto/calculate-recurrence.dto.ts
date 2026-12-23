import { Recurrence } from "@app/shared";
import { HttpException, HttpStatus, Logger } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsDate, isISO8601, IsNotEmpty, IsOptional, ValidateNested } from "class-validator";

export class CalculateRecurrenceDto {

    @IsNotEmpty()
    @ValidateNested()
    @Type(() => Recurrence)
    recurrence: Recurrence;

    @IsNotEmpty()
    @ValidateNested()
    @Type(() => Recurrence)
    dueRecurrence: Recurrence;

    @IsNotEmpty()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "startAt" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    startDate: Date;

    @IsNotEmpty()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "startAt" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    endDate: Date;
}
