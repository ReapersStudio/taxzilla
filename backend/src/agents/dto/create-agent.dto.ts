import { IsMongoId, IsOptional, IsUUID } from "class-validator";
import { CreateUserDto } from "src/users/dto/create-user.dto";
export class CreateAgentDto extends CreateUserDto {
    @IsOptional()
    @IsUUID()
    createdBy: string;

    @IsOptional()
    @IsMongoId()
    branch: string;
}