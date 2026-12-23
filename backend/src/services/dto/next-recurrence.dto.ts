import { transformToDate } from "@app/shared/utils/transform-to-date";
import { Transform } from "class-transformer";
import { IsDate, IsOptional } from "class-validator";

export class NextRecurrenceDto {

    @IsOptional()
    @Transform(transformToDate)
    @IsDate()
    startDate: Date;

}