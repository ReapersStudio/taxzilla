import { IsNotEmpty, IsOptional } from "class-validator";

export class CreateVerticalDto {

    @IsNotEmpty()
    name: string;

    @IsOptional()
    description: string;
}