import { Price } from "@app/shared/model/schema/price.schema";
import { Type } from "class-transformer";
import { IsOptional, ValidateNested } from "class-validator";
import { Types } from "mongoose";

export class UpdateServicePricingDto {

    @IsOptional()
    @ValidateNested()
    @Type(() => Price)
    fees: [Price];

    @IsOptional()
    @ValidateNested()
    @Type(() => Price)
    totalAmount: Price;

    @IsOptional()
    updatedBy: string;

    @IsOptional()
    updatedOn: Date;

}