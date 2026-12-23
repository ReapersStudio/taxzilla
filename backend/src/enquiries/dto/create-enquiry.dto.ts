import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsArray, IsDate, isISO8601, IsMongoId, IsNotEmpty, IsOptional, IsUUID, ValidateIf, ValidateNested } from "class-validator";

export class MultiServiceDto {
    @IsNotEmpty()
    @IsMongoId()
    service: string;

    @IsOptional()
    serviceFor: string;

    @IsOptional()
    serviceRemark: string;
}

export class CreateEnquiryDto {

    @IsNotEmpty()
    @IsMongoId()
    account: string;

    @IsOptional()
    @IsUUID()
    agent: string | null;

    @IsNotEmpty()
    @IsUUID()
    assignedTo: string;

    @IsOptional()
    @IsMongoId()
    branch: string;

    @IsOptional()
    @IsUUID()
    createdBy: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "enquiredOn" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    enquiredOn: Date;

    @IsOptional()
    enquiryId: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "followup" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    followup: Date;

    @IsOptional()
    @IsMongoId()
    service: string;

    @IsOptional()
    serviceFor: string;

    @IsOptional()
    serviceRemark: string;

    @ValidateIf(o => o.service == undefined)
    @IsNotEmpty()
    @IsArray()
    @ValidateNested({ each: true })
    @Type(() => MultiServiceDto)
    services: MultiServiceDto[];

}