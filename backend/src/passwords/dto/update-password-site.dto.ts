import { IsOptional, IsNumber, IsNotEmpty, IsUrl, IsInt, Max } from "class-validator";

export class UpdatePasswordSiteDto {

    @IsOptional()
    @IsInt()
    @Max(3653)
    expiresInDays: number;

    @IsOptional()
    title: string;

    @IsOptional()
    @IsUrl()
    url: string;

}
