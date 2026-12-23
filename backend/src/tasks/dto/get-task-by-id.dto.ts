import { IsMongoId, IsNotEmpty, IsOptional } from "class-validator";

export class GetTaskByIdDto {

    @IsNotEmpty()
    @IsMongoId()
    id: string;

    @IsOptional()
    isActive: boolean;

}