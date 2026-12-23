import { Address, ContactNumber, PersonName } from '@app/shared';
import { UserType } from '@app/shared/model/enum/user-type.enum';
import { HttpException, HttpStatus } from '@nestjs/common';
import { Transform, TransformFnParams, Type } from 'class-transformer';
import { IsDate, IsEmail, IsEnum, isISO8601, IsNotEmpty, IsOptional, IsString, IsUUID, Matches, MinLength, ValidateNested } from 'class-validator';

export class CreateUserDto {

    @IsOptional()
    @IsUUID()
    createdBy?: string;

    @IsNotEmpty()
    name: PersonName;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "dob" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    dob: Date;

    @IsOptional()
    @IsEmail()
    @Transform(({ value }: TransformFnParams) => value?.trim())
    email: string;

    @IsNotEmpty()
    @ValidateNested()
    @Type(() => ContactNumber)
    contactNumber: ContactNumber;

    @IsOptional()
    @ValidateNested()
    @Type(() => Address)
    address: Address;

    @IsOptional()
    @IsString()
    @Transform(({ value }: TransformFnParams) => value?.trim())
    gender: string;

    @IsOptional()
    @IsEnum(UserType)
    userType: string;

    @IsOptional()
    @IsString({ message: 'Password must be a string' })
    @MinLength(8, { message: 'Password must be at least 8 characters long' })
    @Transform(({ value }: TransformFnParams) => value?.trim())
    @Matches(/(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)/, {
        message:
            'Password must contain at least 1 number, 1 lowercase letter, 1 uppercase letter, and 1 special character',
    })
    password: string;

    @IsOptional()
    @IsUUID()
    referredBy?: string;
}
