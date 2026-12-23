import { AccountType, ContactNumber, EntityType } from "@app/shared";
import { CoreBusiness } from "@app/shared/model/enum/core-business.enum";
import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsArray, IsDate, IsEmail, IsEnum, IsInt, isISO8601, IsMongoId, IsNotEmpty, IsNumber, IsOptional, IsUUID, Length } from "class-validator";
import { Types } from "mongoose";

export class CreateAccountDto {

    @IsOptional()
    @IsInt()
    aadharNo?: number;

    @IsEnum(AccountType)
    accountType: AccountType;

    @IsOptional()
    @IsMongoId()
    branch: string;

    @IsNotEmpty()
    contactNumbers: ContactNumber[];

    @IsOptional()
    @IsArray()
    @IsEnum(CoreBusiness, { each: true })
    @Type(() => String)
    coreBusiness: string[];

    @IsOptional()
    cinNo?: string;

    @IsUUID()
    clientId: string;

    @IsOptional()
    @IsUUID()
    createdBy?: string;

    @IsOptional()
    @IsUUID()
    cro?: string;

    @IsOptional()
    @IsUUID()
    agent?: string;

    @IsOptional()
    @IsNumber()
    employeeCount?: number;

    @IsOptional()
    @IsEnum(EntityType)
    entityType?: EntityType;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "incorporationDate" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    incorporationDate?: Date;

    @IsOptional()
    @IsMongoId()
    industry?: Types.ObjectId;

    @IsNotEmpty()
    name: string;

    @IsOptional()
    @Length(10, 10)
    panNo?: string;

    @IsOptional()
    @IsEmail()
    primaryEmail?: string;

    @IsOptional()
    @IsMongoId()
    subIndustry?: Types.ObjectId;

    @IsOptional()
    @IsNumber()
    turnOver?: number;

}