import { IsMongoId, IsNotEmpty, IsOptional, IsUUID } from "class-validator";

export class CreateDocTypeDto {

    @IsNotEmpty()
    name: string;

    @IsOptional()
    @IsUUID()
    createdBy: string;

}