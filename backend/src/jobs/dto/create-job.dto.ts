import { PaymentStatus, Recurrence, RepeatType } from "@app/shared";
import { JobStatus } from "@app/shared/model/enum/job-status.enum";
import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsMongoId, IsOptional, isISO8601, IsDate, IsEnum, ValidateNested, IsUUID, IsBoolean, IsNotEmpty } from "class-validator";
import { DocumentStatus } from "../entities/enum/document-status.enum";

export class CreateJobDto {

    @IsNotEmpty()
    @IsMongoId()
    account: string;

    @IsOptional()
    @IsUUID()
    agent: string | null;

    @IsOptional()
    @IsUUID()
    assignedTo: string[];

    @IsOptional()
    @IsMongoId()
    branch: string;

    @IsOptional()
    @IsBoolean()
    canRecur: boolean;

    @IsOptional()
    @IsUUID()
    createdBy: string;

    @IsOptional()
    @IsMongoId()
    createdFrom: string;

    @IsOptional()
    @IsUUID()
    cro: string;

    @IsOptional()
    @IsEnum(DocumentStatus)
    documentStatus: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "dueDate" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    dueAt: Date = new Date();

    @IsOptional()
    jobId: string;

    @IsOptional()
    name: string;

    @IsOptional()
    @ValidateNested()
    @Type(() => Recurrence)
    recurrence: Recurrence;

    @IsOptional()
    @IsEnum(RepeatType)
    repeatType: string;

    @IsOptional()
    @IsMongoId()
    parent: string;

    @IsOptional()
    @IsEnum(PaymentStatus)
    paymentStatus: string;

    @IsOptional()
    periodRemark: string;

    @IsNotEmpty()
    @IsMongoId()
    service: string;

    @IsOptional()
    serviceFor: string;

    @IsOptional()
    serviceRemark: string;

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

    @IsOptional()
    status: string = JobStatus.incomplete;

}