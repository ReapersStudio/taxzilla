import { ReasonType } from "@app/shared/model/enum/reason-type.enum";
import { IsEnum, IsOptional } from "class-validator";

export class GetReasonDto {

    @IsOptional()
    search: string;

    @IsOptional()
    @IsEnum(ReasonType)
    type: string;

}