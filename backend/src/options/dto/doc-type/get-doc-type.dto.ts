import { SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Transform } from "class-transformer";
import { IsBoolean, IsEnum, IsOptional } from "class-validator";

export class GetDocTypeDto {

    @IsOptional()
    name: string;

    @IsOptional()
    @IsEnum(BasicSortBy)
    sortBy: string = BasicSortBy.name;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.asc;

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

}