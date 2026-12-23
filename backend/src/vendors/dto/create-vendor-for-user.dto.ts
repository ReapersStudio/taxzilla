import { IsArray, IsMongoId, IsNotEmpty, IsUUID } from "class-validator";
import { Types } from "mongoose";

export class CreateVendorForUserDto {

    @IsNotEmpty()
    @IsUUID()
    userId: string;


    @IsNotEmpty()
    @IsArray()
    @IsMongoId({ each: true })
    vendorTypes: string[];

}