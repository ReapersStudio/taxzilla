import { ManagedBy, PaymentStatus, SortOrder } from "@app/shared";
import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsOptional, IsEnum, IsBoolean, IsArray, IsDate, isISO8601, IsMongoId, IsString, IsUUID } from "class-validator";
import { DocumentStatus } from "../entities/enum/document-status.enum";
import { GetJobsDto } from "./get-jobs.dto";

export enum JobSortBy {
    name = 'name',
    createdAt = 'createdAt',
    updatedAt = 'updatedAt',
    dueAt = 'dueAt',
    status = 'status',
    assignedTo = 'assignedTo.name',
    account = 'account.name',
    cro = 'cro.name.first',
    service = 'service.name',
    vertical = 'service.vertical.name',
    jobId = 'jobId',
}


export class GetJobsSanitizedDto extends GetJobsDto {

    @IsOptional()
    @IsArray()
    @IsUUID("4", { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    assignedTo: string[];

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    account: string[];

    @IsOptional()
    @IsArray()
    @IsUUID("4", { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    agent: string[];

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isCancelled?: boolean;


    @IsOptional()
    @IsArray()
    @IsUUID("4", { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    cro: string[];

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "createdAtBefore" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    createdAtBefore: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "createdAtAfter" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    createdAtAfter: Date;

    @IsOptional()
    @IsArray()
    @IsEnum(DocumentStatus, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    documentStatus: string[];

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "dueAtBefore" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    dueAtBefore: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "dueAtAfter" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    dueAtAfter: Date;

    @IsOptional()
    @IsString()
    jobId: string;

    @IsOptional()
    @IsMongoId()
    parent: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "startBefore" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    startBefore: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "endBefore" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    endBefore: Date;

    @IsOptional()
    @IsEnum(ManagedBy)
    managedBy: string;

    @IsOptional()
    @IsArray()
    @IsEnum(PaymentStatus, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    paymentStatus: string[];

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    service: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    status: string[];

    @IsOptional()
    @IsUUID()
    userId: string;

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    vertical: string[];

    @IsOptional()
    @IsEnum(JobSortBy)
    sortBy: string = JobSortBy.dueAt;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.desc;

    @IsOptional()
    @Type(() => Number)
    page: number = 1;

    @IsOptional()
    @Type(() => Number)
    limit: number = 10;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

}