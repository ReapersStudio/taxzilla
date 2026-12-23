import { IsEmail, IsNotEmpty, IsOptional, ValidateNested } from 'class-validator';
import { ContactNumber } from '@app/shared';
import { Type } from 'class-transformer';

export class UpdateContactDto {

    @IsOptional()
    @IsNotEmpty()
    @IsEmail()
    email: string;

    @IsOptional()
    @ValidateNested()
    @Type(() => ContactNumber)
    contactNumber: ContactNumber;

}