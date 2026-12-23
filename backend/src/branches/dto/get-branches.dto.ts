import { SortOrder } from "@app/shared";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsEnum, IsOptional, IsString } from "class-validator";

export enum BranchSortBy {
    name = 'name',
    createdAt = 'createdAt',
    updatedAt = 'updatedAt'
}

export class GetBranchesDto {

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    country?: string[];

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
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    state?: string[];

    @IsOptional()
    @IsEnum(BranchSortBy)
    sortBy: string = BranchSortBy.name;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.asc;

}