import { IsMongoId, IsNotEmpty, IsNumber, IsOptional, IsUrl, IsUUID } from "class-validator";

export class CreatePasswordSiteDto {

    @IsOptional()
    @IsUUID()
    createdBy: string;

    @IsOptional()
    @IsNumber()
    expiresInDays: number;

    @IsNotEmpty()
    title: string;

    @IsOptional()
    @IsUrl()
    url: string;

}
