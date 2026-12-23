import { IsDate, isISO8601, IsMongoId, IsOptional, IsString, IsUUID, ValidateNested } from 'class-validator';
import { Address, PersonName } from '@app/shared';
import { Transform, Type } from 'class-transformer';
import { HttpException, HttpStatus } from '@nestjs/common';

export class UpdateUserDto {

    @IsOptional()
    @ValidateNested()
    @Type(() => PersonName)
    name: PersonName;

    @IsOptional()
    @ValidateNested()
    @Type(() => Address)
    address: Address;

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
    @IsString()
    gender: string;

    @IsOptional()
    @IsUUID()
    referredBy: string;

}
