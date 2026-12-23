import { IsNotEmpty, IsOptional, IsMongoId, IsUUID } from "class-validator";

export class UpdateDocTypeDto {

    @IsNotEmpty()
    name: string;

    @IsOptional()
    @IsUUID()
    updatedBy: string;

}
