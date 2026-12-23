import { IsMongoId, IsNotEmpty, IsOptional } from "class-validator";

export class DeactivateJobDto {

    @IsNotEmpty()
    @IsMongoId()
    id: string;

    @IsOptional()
    reason: string;

}