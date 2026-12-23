import { IsHexColor, IsNotEmpty } from "class-validator";

export class CreateTaskStatusDto {

    @IsNotEmpty()
    name: string;

    @IsNotEmpty()
    @IsHexColor()
    color: string;

}