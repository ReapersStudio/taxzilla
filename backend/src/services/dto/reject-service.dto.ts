import { IsMongoId, IsNotEmpty } from "class-validator";

export class RejectServiceDto {
    
    @IsNotEmpty()
    @IsMongoId()
    replaceWith: string;

}