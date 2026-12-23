import { IsMongoId, IsNotEmpty } from "class-validator";
import { Types } from "mongoose";

export class UpdateCompliantServiceDto {
    
    @IsNotEmpty()
    @IsMongoId()
    service: Types.ObjectId;
    
}