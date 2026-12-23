import { transformToDate } from "@app/shared/utils/transform-to-date";
import { Transform } from "class-transformer";
import { IsDate, IsMongoId, IsNotEmpty, IsOptional } from "class-validator";
import { Types } from "mongoose";

export class AddCompliantJobDto { 

    @IsNotEmpty()
    @IsMongoId()
    account: Types.ObjectId;

    @IsNotEmpty()
    @IsMongoId()
    service: Types.ObjectId;

    @IsOptional()
    serviceFor: string;

    @IsOptional()
    serviceRemark: string;

    @IsNotEmpty()
    @Transform(transformToDate)
    @IsDate()
    startAt: Date;

    @IsNotEmpty()
    @Transform(transformToDate)
    @IsDate()
    dueAt: Date;

}