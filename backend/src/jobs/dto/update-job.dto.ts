import { PaymentStatus, Priority } from '@app/shared';
import { BadRequestException, HttpException, HttpStatus } from '@nestjs/common';
import { Transform } from 'class-transformer';
import { IsOptional, IsUUID, IsEnum, isISO8601, IsDate, IsNotEmpty, IsMongoId, IsString, IsISO8601, IsBoolean } from 'class-validator';
import { DocumentStatus } from '../entities/enum/document-status.enum';
import { transformToDate } from '@app/shared/utils/transform-to-date';

export class UpdateJobDto {

    @IsOptional()
    @IsMongoId()
    account: string;

    @IsOptional()
    @IsUUID()
    agent: string | null;

    @IsOptional()
    @IsUUID()
    assignedTo: string[];

    @IsOptional()
    @IsBoolean()
    canRecur: boolean;

    @IsOptional()
    @IsUUID()
    cro: string;

    @IsOptional()
    @IsEnum(DocumentStatus)
    documentStatus: string;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    dueAt: Date;

    @IsOptional()
    @IsNotEmpty()
    @IsMongoId()
    id: string;

    @IsOptional()
    @IsString()
    name: string;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    nextOccurrence: Date;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    nextOccurrenceDueAt: Date;

    @IsOptional()
    @IsEnum(PaymentStatus)
    paymentStatus: string;

    @IsOptional()
    periodRemark: string;

    @IsOptional()
    @IsEnum(Priority)
    priority: string;

    @IsOptional()
    @IsString()
    serviceFor: string;

    @IsOptional()
    @IsString()
    serviceRemark: string;

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    startAt: Date;

}
