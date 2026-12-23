import { AccountType } from "@app/shared";
import { IsEnum, IsMongoId, IsOptional, IsString, IsUUID } from "class-validator";
import { CreateUserDto } from "src/users/dto/create-user.dto";

export class CreateClientDto extends CreateUserDto {
    @IsEnum(AccountType)
    accountType: AccountType;

    @IsOptional()
    @IsString()
    businessName: string;

    @IsOptional()
    @IsUUID()
    cro?: string;

    @IsOptional()
    @IsUUID()
    agent?: string;

    @IsOptional()
    @IsMongoId()
    branch: string;

    @IsOptional()
    @IsUUID()
    referredBy?: string;
}