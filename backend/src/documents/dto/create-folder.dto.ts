import { IsMongoId, IsNotEmpty, IsOptional, IsUUID } from "class-validator";

export class CreateFolderDto {

    @IsOptional()
    @IsMongoId()
    account: string | null;

    @IsOptional()
    docOfEntity: string;

    @IsOptional()
    @IsMongoId()
    docOfEntityId: string;

    @IsOptional()
    @IsMongoId()
    docOfEntityChildId: string;

    @IsNotEmpty()
    name: string;

    @IsOptional()
    @IsMongoId()
    parent: string | null;

}
