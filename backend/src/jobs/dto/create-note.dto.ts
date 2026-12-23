import { IsNotEmpty, IsString } from "class-validator";

export class CreateNoteDto {

    @IsNotEmpty()
    @IsString()
    note: string;

}