import { SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsEnum, IsMongoId, IsOptional, IsString } from "class-validator";

export class GetServicesDto {

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isApproved?: boolean;

    @IsOptional()
    @IsString()
    name?: string;

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    vertical?: string[];

    @IsOptional()
    @IsEnum(BasicSortBy)
    sortBy: string = BasicSortBy.name;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.asc;

    @IsOptional()
    @Type(() => Number)
    page: number = 1;

    @IsOptional()
    @Type(() => Number)
    limit: number = 10;

}