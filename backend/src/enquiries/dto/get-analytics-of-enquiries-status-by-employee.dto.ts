import { EnquiryStatus } from "@app/shared";
import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsArray, IsDate, IsEnum, isISO8601, isMongoId, IsNotEmpty, IsOptional, IsUUID, isUUID } from "class-validator";
import { Types } from "mongoose";

export class GetAnalyticsOfEnquiriesStatusByEmployeeDto {

    @IsNotEmpty()
    @IsUUID()
    employee: string;

    @IsNotEmpty()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "endDate" should be a valid ISO8601 date string`, HttpStatus.BAD_REQUEST)
        }
        return new Date(value)
    })
    @IsDate()
    endDate: Date;


    @IsNotEmpty()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "startDate" should be a valid ISO8601 date string`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    startDate: Date;

}