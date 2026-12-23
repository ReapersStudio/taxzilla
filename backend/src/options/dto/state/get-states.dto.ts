import { SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsEnum, IsMongoId, IsOptional, IsString } from "class-validator";

export class GetStatesDto {

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    country?: string[];

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsEnum(BasicSortBy)
    sortBy: string = BasicSortBy.name;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.asc;

}