import { IsMongoId, IsNotEmpty, IsOptional, IsUUID } from "class-validator";
import { CreateNoteDto } from "./create-note.dto";

export class CreateJobNoteDto extends CreateNoteDto {

    @IsOptional()
    @IsUUID()
    by: string;

    @IsNotEmpty()
    @IsMongoId()
    jobId: string;

}