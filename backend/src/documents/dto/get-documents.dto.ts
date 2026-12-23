import { DocumentType, FileType, SortOrder } from "@app/shared";
import { BasicSortBy } from "@app/shared/model/enum/basic-sort-by.enum";
import { Transform } from "class-transformer";
import { IsBoolean, IsEnum, IsMongoId, IsNotEmpty, IsOptional, IsUUID } from "class-validator";

export class GetDocumentsDto {

    @IsOptional()
    @IsMongoId()
    account?: string | null;

    @IsOptional()
    @IsEnum(DocumentType)
    docType?: string;

    @IsOptional()
    @IsEnum(FileType)
    fileType?: string;

    @IsOptional()
    @IsMongoId()
    id?: string;

    @IsOptional()
    name?: string;

    @IsOptional()
    @IsMongoId()
    parent?: string | null;

    @IsBoolean()
    @IsOptional()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsEnum(BasicSortBy)
    sortBy: string = BasicSortBy.name;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.asc;

}