import { IsMongoId, IsOptional, IsString } from "class-validator";

export class UpdateDocumentDto {

    @IsOptional()
    @IsString()
    name?: string;

    @IsOptional()
    @IsString()
    description?: string;

    @IsOptional()
    @IsMongoId()
    reqDocType: string;

}
