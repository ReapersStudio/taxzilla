import { ManagedBy, PaymentStatus, SortOrder, transformToDate } from "@app/shared";
import { Transform, Type } from "class-transformer";
import { IsOptional, IsEnum, IsBoolean, IsArray, IsDate, isISO8601, IsMongoId, IsString, IsUUID } from "class-validator";
import { DocumentStatus } from "../entities/enum/document-status.enum";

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


export class GetJobsDto {

    @IsOptional()
    @IsArray()
    @IsUUID("4", { each: true })
    @Type(() => String)
    assignedTo: string[];

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    account: string[];

    @IsOptional()
    @IsArray()
    @IsUUID("4", { each: true })
    @Type(() => String)
    agent: string[];

    @IsOptional()
    @IsBoolean()
    canRecur?: boolean;

    @IsOptional()
    @IsArray()
    @IsUUID("4", { each: true })
    @Type(() => String)
    cro: string[];

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    createdAtBefore: Date;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    createdAtAfter: Date;

    @IsOptional()
    @IsArray()
    @IsEnum(DocumentStatus, { each: true })
    @Type(() => String)
    documentStatus: string[];

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    dueAtBefore: Date;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    dueAtAfter: Date;

    @IsOptional()
    @IsString()
    jobId: string;

    @IsOptional()
    @IsBoolean()
    isCancelled?: boolean;

    @IsOptional()
    @IsMongoId()
    parent: string;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    startBefore: Date;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    endBefore: Date;

    @IsOptional()
    @IsEnum(ManagedBy)
    managedBy: string;

    @IsOptional()
    @IsArray()
    @IsEnum(PaymentStatus, { each: true })
    @Type(() => String)
    paymentStatus: string[];

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    service: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    status: string[];

    @IsOptional()
    @IsUUID()
    userId: string;

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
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
    isActive?: boolean;

}