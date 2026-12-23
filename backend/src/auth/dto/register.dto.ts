import { Address, ContactNumber, PersonName } from '@app/shared';
import { UserType } from '@app/shared/model/enum/user-type.enum';
import { HttpException, HttpStatus } from '@nestjs/common';
import { Transform, Type } from 'class-transformer';
import { IsDate, IsEmail, IsEnum, isISO8601, IsNotEmpty, IsOptional, IsString, Matches, MinLength, ValidateNested } from 'class-validator';

export class RegisterDto {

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
  
  @IsNotEmpty()
  @IsEmail()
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
  @IsNotEmpty()
  gender: string;

  @IsOptional()
  @IsEnum(UserType)
  userType: string;

  @IsOptional()
  @IsString({ message: 'Password must be a string' })
  @MinLength(8, { message: 'Password must be at least 8 characters long' })
  @Matches(/(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)/, {
    message:
      'Password must contain at least 1 number, 1 lowercase letter, 1 uppercase letter, and 1 special character',
  })
  password: string;

}
