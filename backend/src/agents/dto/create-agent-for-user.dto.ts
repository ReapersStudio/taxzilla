import { IsMongoId, IsNotEmpty, IsOptional, IsUUID } from "class-validator";
import { Types } from "mongoose";

export class CreateAgentForUserDto {

    @IsNotEmpty()
    @IsUUID()
    userId: string;

}