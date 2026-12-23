import { Transform } from "class-transformer";
import { IsOptional } from "class-validator";

export class GetConfigsDto {

    @IsOptional()
    @Transform(({ value }) => value.split(','), { toClassOnly: true })
    select: string[] = [];

}