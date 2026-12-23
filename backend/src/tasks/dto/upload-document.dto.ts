import { IsMongoId, IsNotEmpty } from "class-validator";

export class UploadTaskDocumentDto {

    @IsNotEmpty()
    @IsMongoId()
    taskId: string;

}