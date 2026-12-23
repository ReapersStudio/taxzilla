import { IsMongoId, IsNotEmpty } from "class-validator";

export class GetJobByIdDto {

    @IsNotEmpty()
    @IsMongoId()
    id: string;
}