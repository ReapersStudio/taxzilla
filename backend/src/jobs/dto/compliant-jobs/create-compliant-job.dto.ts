import { IsMongoId, IsNotEmpty } from "class-validator";
import { Types } from "mongoose";

export class CreateCompliantJobDto { 

    @IsNotEmpty()
    @IsMongoId()
    job: Types.ObjectId;

}