import { RegistrationStatus } from "@app/shared/model/enum/registration-status.enum";
import { Transform, Type } from "class-transformer";
import { IsArray, IsBoolean, IsEnum, IsMongoId, IsOptional, IsString, IsUUID } from "class-validator";

export class GetUsersDto {

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    country?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, {each: true})
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    createdBy?: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    district?: string[];

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isActive?: boolean;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isAgent?: boolean;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isClient?: boolean;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isEmployee?: boolean;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isVendor?: boolean;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isJobSeeker?: boolean;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isEmailVerified?: boolean;

    @IsOptional()
    @IsBoolean()
    @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isPhoneNumberVerified?: boolean;

    @IsOptional()
    @IsArray()
    @IsEnum(RegistrationStatus, { each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    registrationStatus?: string[];

    @IsOptional()
    @IsArray()
    @IsUUID(4, {each: true})
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    referredBy?: string[];

    @IsOptional()
    search?: string;

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    @Transform(({ value }) => value.split(','))
    state?: string[];

}