import { EnquiryStatus, ManagedBy, SortOrder } from "@app/shared";
import { BadRequestException, HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsDate, IsEnum, isISO8601, IsMongoId, IsOptional, IsString, IsUUID, ValidateIf } from "class-validator";

export enum EnquirySortBy {
    createdAt = 'createdAt',
    updatedAt = 'updatedAt',
    enquiredOn = 'enquiredOn',
    followup = 'followup',
    enquiryId = 'enquiryId',
    serviceName = 'service.name',
    verticalName = 'service.vertical.name',
    accountName = 'account.name'
}

export class GetEnquiriesDto {

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    account?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    agent?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    assignedTo?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    createdBy?: string[];

    @IsOptional()
    enquiryId: string;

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
    enquiredOnStartDate: Date;

    @IsOptional()
    @ValidateIf(o => o.enquiredOnStartDate != undefined)
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "enquiredOn" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    enquiredOnEndDate: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "followupStartDate" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    followupStartDate: Date;

    @IsOptional()
    @ValidateIf(o => o.enquiredOnStartDate != undefined)
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "followupEndDate" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    followupEndDate: Date;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsEnum(ManagedBy)
    managedBy?: string;

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    service?: string[];

    @IsOptional()
    @IsArray()
    @IsEnum(EnquiryStatus, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    status?: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    vertical?: string[];


    @IsOptional()
    @IsEnum(EnquirySortBy)
    sortBy: string = EnquirySortBy.followup;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.desc;

    @IsOptional()
    @Type(() => Number)
    page: number = 1;

    @IsOptional()
    @Type(() => Number)
    limit: number = 10;


}