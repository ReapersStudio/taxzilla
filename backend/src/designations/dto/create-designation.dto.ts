import { IsNotEmpty } from "class-validator";

export class CreateDesignationDto {

    @IsNotEmpty()
    name: string;

}
