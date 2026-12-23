import { ReasonType } from "@app/shared/model/enum/reason-type.enum";
import { IsEnum, IsNotEmpty } from "class-validator";

export class CreateReasonDto {

    @IsNotEmpty()
    reason: string;

    @IsNotEmpty()
    @IsEnum(ReasonType)
    type: string;

}
