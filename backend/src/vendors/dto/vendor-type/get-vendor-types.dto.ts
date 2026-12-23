import { SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsEnum, IsMongoId, IsOptional, IsString, IsUUID } from "class-validator";

export class GetVendorTypesDto {

    @IsOptional()
    @IsArray()
    @IsUUID(4, {each: true})
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    createdBy?: string[];

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsString()
    name?: string;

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