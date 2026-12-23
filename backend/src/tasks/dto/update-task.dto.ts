import { IsNotEmpty, IsMongoId, IsDate, isISO8601, IsOptional, IsString, IsEnum, IsUUID, IsArray } from 'class-validator';
import { Transform } from 'class-transformer';
import { Priority } from '@app/shared';
import { HttpException, HttpStatus } from '@nestjs/common';

export class UpdateTaskDto {

    @IsOptional()
    @IsArray()
    @IsUUID(4, {each: true})
    assignedTo: string[];

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "dueAt" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    dueAt: Date;

    @IsOptional()
    @IsMongoId()
    id: string;

    @IsOptional()
    @IsString()
    name: string;

    @IsOptional()
    @IsEnum(Priority)
    priority: string;

    @IsOptional()
    @IsUUID()
    reportingTo: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "startAt" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    startAt: Date;

}