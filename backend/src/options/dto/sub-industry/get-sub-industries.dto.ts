import { SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsEnum, IsMongoId, IsOptional } from "class-validator";

export class GetSubIndustriesDto {

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    industry?: string[];

    @IsOptional()
    @IsEnum(BasicSortBy)
    sortBy: string = BasicSortBy.name;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.asc;

}