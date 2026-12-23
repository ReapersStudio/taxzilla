import { IsHexColor, IsNotEmpty } from "class-validator";

export class UpdateTaskStatusDto {

    @IsNotEmpty()
    @IsHexColor()
    color: string;

}