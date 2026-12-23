import { IsNotEmpty } from "class-validator";

export class RejectDocumentDto {

    @IsNotEmpty()
    reason: string;

}