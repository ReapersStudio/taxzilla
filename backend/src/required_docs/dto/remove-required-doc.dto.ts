import { IsNotEmpty, IsMongoId } from "class-validator";

export class RemoveRequiredDocDto {

    @IsNotEmpty()
    @IsMongoId()
    docType: string;


}
