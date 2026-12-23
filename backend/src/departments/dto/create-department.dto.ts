import { IsNotEmpty, IsOptional } from "class-validator";

export class CreateDepartmentDto {

    @IsNotEmpty()
    name: string;

    @IsOptional()
    description: string;

    @IsNotEmpty()
    code: string;

}
