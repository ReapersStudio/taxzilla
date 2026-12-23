import { IsMongoId, IsNotEmpty } from "class-validator";

export default class UploadTaskDocumentDto {

    @IsNotEmpty()
    @IsMongoId()
    taskId: string;

}