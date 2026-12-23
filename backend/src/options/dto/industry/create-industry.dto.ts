import { IsNotEmpty } from "class-validator";

export class CreateIndustryDto {

    @IsNotEmpty()
    name: string;

}