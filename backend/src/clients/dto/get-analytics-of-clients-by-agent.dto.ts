import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform } from "class-transformer";
import { IsDate, isISO8601, isMongoId, IsNotEmpty, IsOptional, isUUID, IsUUID } from "class-validator";
import { Types } from "mongoose";


export class GetAnalyticsOfClientsByAgentDto {

    @IsNotEmpty()
    @IsUUID()
    agent: string;

    @IsOptional()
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

    @IsOptional()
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