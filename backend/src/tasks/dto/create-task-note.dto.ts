import { IsMongoId, IsNotEmpty, IsOptional, IsString, IsUUID } from "class-validator";

export class CreateTaskNoteDto {

    @IsOptional()
    @IsUUID()
    by: string;

    @IsNotEmpty()
    @IsString()
    note: string;

    @IsOptional()
    @IsMongoId()
    taskId: string;

}