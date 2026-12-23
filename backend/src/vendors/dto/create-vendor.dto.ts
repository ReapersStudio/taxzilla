import { IsArray, IsMongoId, IsNotEmpty, IsOptional, IsUUID } from "class-validator";
import { CreateUserDto } from "src/users/dto/create-user.dto";

export class CreateVendorDto extends CreateUserDto {
    @IsOptional()
    @IsUUID()
    createdBy: string;

    @IsNotEmpty()
    @IsArray()
    @IsMongoId({ each: true })
    vendorTypes: string[];

    @IsOptional()
    @IsMongoId()
    branch: string;
}