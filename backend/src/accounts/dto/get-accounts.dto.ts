import { AccountType, EntityType, ManagedBy, SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { CoreBusiness } from "@app/shared/model/enum/core-business.enum";
import { BadRequestException } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsDate, IsEnum, isISO8601, IsMongoId, IsNumber, IsOptional, IsString, IsUUID } from "class-validator";

export class GetAccountsDto {

    @IsOptional()
    @IsArray()
    @IsEnum(AccountType, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    accountType?: AccountType;

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    agent?: string[];

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    branch?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    client?: string[];

    @IsOptional()
    @IsArray()
    @IsEnum(CoreBusiness, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    coreBusiness?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    cro?: string[];

    @IsOptional()
    @Transform(({ value }) => parseInt(value))
    @IsNumber()
    employeeCountFrom?: number;

    @IsOptional()
    @Transform(({ value }) => parseInt(value))
    @IsNumber()
    employeeCountTo?: number;

    @IsOptional()
    @IsArray()
    @IsEnum(EntityType, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    entityType?: EntityType;

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    industry?: string[];

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "incorporationDateFrom" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    incorporationDateFrom?: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "incorporationDateTo" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    incorporationDateTo?: Date;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsEnum(ManagedBy)
    managedBy?: ManagedBy;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "managedUntilFrom" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    managedUntilFrom?: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "managedUntilTo" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    managedUntilTo?: Date;

    @IsOptional()
    @IsString()
    name?: string;

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    subIndustry?: string[];

    @IsOptional()
    @Transform(({ value }) => parseInt(value))
    @IsNumber()
    turnoverFrom?: number;

    @IsOptional()
    @Transform(({ value }) => parseInt(value))
    @IsNumber()
    turnoverTo?: number;

    @IsOptional()
    @IsEnum(BasicSortBy)
    sortBy: string = BasicSortBy.createdAt;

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