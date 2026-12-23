import { IsDate, isISO8601, IsMongoId, IsNotEmpty, IsOptional, IsString, IsUUID, Matches, MinLength, ValidateNested } from "class-validator";
import { PersonName } from "libs/shared/src/model/schema/name.schema";
import { Transform, Type } from "class-transformer";
import { ContactNumber } from "@app/shared/model/schema/contact-number.schema";
import { Address } from "@app/shared/model/schema/address.schema";
import { RegisterDto } from "src/auth/dto/register.dto";
import { HttpException, HttpStatus } from "@nestjs/common";

export class CreateEmployeeDto extends RegisterDto {

  @IsNotEmpty()
  @ValidateNested()
  @Type(() => PersonName)
  name: PersonName;

  @IsNotEmpty()
  @ValidateNested()
  @Type(() => ContactNumber)
  contactNumber: ContactNumber;

  @IsNotEmpty()
  @IsMongoId()
  branch: string;

  @IsNotEmpty()
  @IsMongoId()
  department: string;

  @IsNotEmpty()
  @IsMongoId()
  designation: string;

  @IsNotEmpty()
  @Transform(({ value }) => {
    const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
    if (!isValidDate) {
      throw new HttpException(`Property "joinedOn" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
    }
    return new Date(value);
  })
  @IsDate()
  joinedOn: Date;

  @IsNotEmpty()
  employeeId: string;

  @IsNotEmpty()
  gender: string;

  @IsNotEmpty()
  @ValidateNested()
  @Type(() => Address)
  address: Address;

  @IsString({ message: 'Password must be a string' })
  @MinLength(8, { message: 'Password must be at least 8 characters long' })
  @Matches(/(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)/, {
    message:
      'Password must contain at least 1 number, 1 lowercase letter, 1 uppercase letter, and 1 special character',
  })
  password: string;

  @IsOptional()
  @IsUUID()
  reportingTo: string;
}