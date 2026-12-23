import { IsMongoId, IsNotEmpty, IsOptional } from "class-validator";

export class DeactivateTaskDto {

    @IsNotEmpty()
    @IsMongoId()
    id: string;

    @IsOptional()
    reason: string;

}