import { DocOfEntity } from "@app/shared";
import { Type } from "class-transformer";
import { IsEnum, IsMongoId, IsNotEmpty, IsOptional, ValidateIf, ValidateNested } from "class-validator";

export class DocOfDto {

    @IsNotEmpty()
    @IsMongoId()
    id: string;

    @IsOptional()
    @IsMongoId()
    childId: string;

    @IsNotEmpty()
    @IsEnum(DocOfEntity)
    entity: string;

}

export class CreateDocumentDto {

    @IsOptional()
    @IsMongoId()
    parent: string;

    @IsOptional()
    @IsMongoId()
    account: string;

    @IsOptional()
    @IsMongoId()
    child: string;

    @ValidateIf(o => o.parent == undefined && o.account == undefined)
    @ValidateNested()
    @Type(() => DocOfDto)
    docOf: DocOfDto;

    @IsOptional()
    @IsEnum(DocOfEntity)
    entity: string;

    @IsOptional()
    @IsMongoId()
    reqDocType: string;

}
