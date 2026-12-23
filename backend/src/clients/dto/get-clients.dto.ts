import { ManagedBy, SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsEnum, IsMongoId, IsOptional, IsString, IsUUID } from "class-validator";

export class GetClientsDto {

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
    cro?: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    country?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    createdBy?: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    district?: string[];

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsEnum(ManagedBy)
    managedBy?: ManagedBy;

    @IsOptional()
    @IsString()
    name?: string;

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    referredBy?: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    state?: string[];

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