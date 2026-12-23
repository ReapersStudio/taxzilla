import { ManualEnquiryStatus } from "@app/shared";
import { WorkPeriod } from "../entities/work-period.schema";
import { Type } from "class-transformer";
import { IsEnum, IsNotEmpty, IsOptional, ValidateIf } from "class-validator";

export class UpdateEnquiryStatusDto {

    @IsNotEmpty()
    @IsEnum(ManualEnquiryStatus)
    status: string;

    @ValidateIf(o => o.status == ManualEnquiryStatus.cancelled)
    @IsNotEmpty()
    reason: string;

    @IsOptional()
    @Type(() => WorkPeriod)
    workPeriod: WorkPeriod;

}