import { Recurrence } from "@app/shared";
import { RepeatType } from "@app/shared/model/enum/repeat-type.enum";
import { Type } from "class-transformer";
import { ArrayMinSize, IsArray, IsEnum, IsMongoId, IsNotEmpty, IsObject, IsOptional, IsUUID, ValidateNested } from "class-validator";
import { IServiceProcess } from "./service-process.dto";
import { Types } from "mongoose";
import { RecurPeriod } from "../entities/recur-period.schema";

export class ComplianceServicesDto {

    @IsNotEmpty()
    @IsArray()
    @ArrayMinSize(1)
    @IsMongoId({ each: true })
    @Type(() => Types.ObjectId)
    services: Types.ObjectId[];

}

export class CreateServiceDto {

    @IsNotEmpty()
    name: string;

    @IsOptional()
    @ValidateNested()
    @Type(() => ComplianceServicesDto)
    compliantServices: ComplianceServicesDto;

    @IsOptional()
    description: string;

    @IsNotEmpty()
    @ValidateNested()
    @Type(() => IServiceProcess)
    process: IServiceProcess;

    @IsOptional()
    @IsMongoId({ each: true })
    @IsArray()
    @Type(() => Types.ObjectId)
    sites: Types.ObjectId[];

    @IsOptional()
    @IsEnum(RepeatType)
    repeatType: string;

    @IsOptional()
    @ValidateNested()
    @Type(() => Recurrence)
    recurAt: Recurrence;

    @IsOptional()
    @ValidateNested()
    @Type(() => RecurPeriod)
    recurPeriod: RecurPeriod;

    @IsNotEmpty()
    @IsMongoId()
    vertical: string;

    @IsOptional()
    @IsUUID()
    createdBy: string;

}