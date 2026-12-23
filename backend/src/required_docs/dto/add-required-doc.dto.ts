import { IsNotEmpty, IsMongoId, IsOptional, IsBoolean } from "class-validator";
import { Types } from "mongoose";

export class AddRequiredDocDto {

    @IsNotEmpty()
    @IsMongoId()
    docType: Types.ObjectId;


    @IsOptional()
    note: string;


    @IsOptional()
    @IsBoolean()
    isMandatory: boolean;

}
