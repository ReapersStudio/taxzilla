import { IsMongoId, IsNotEmpty } from "class-validator";

export class CreateSubIndustryDto {

    @IsNotEmpty()
    name: string;

    @IsNotEmpty()
    @IsMongoId()
    industry: string;

}