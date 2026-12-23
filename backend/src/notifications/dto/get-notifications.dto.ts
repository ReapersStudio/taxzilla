import { SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Type } from "class-transformer";
import { IsOptional, IsEnum, IsBoolean } from "class-validator";

export class GetNotificationsDto {

    @IsOptional()
    @IsBoolean()
    isRead: boolean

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