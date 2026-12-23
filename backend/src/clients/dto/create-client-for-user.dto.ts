import { AccountType } from "@app/shared";
import { IsEnum, IsMongoId, IsNotEmpty, IsOptional, IsString, IsUUID } from "class-validator";
import { Types } from "mongoose";

export class CreateClientForUserDto {

    @IsNotEmpty()
    @IsUUID()
    userId: string;

    @IsEnum(AccountType)
    accountType: AccountType;

    @IsOptional()
    @IsString()
    businessName: string;
}