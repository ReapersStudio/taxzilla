import { IsMongoId, IsNotEmpty, IsOptional, IsUUID } from "class-validator";

export class CreateVendorTypeDto {

    @IsOptional()
    @IsUUID()
    createdBy: string;

    @IsNotEmpty()
    name: string;

}