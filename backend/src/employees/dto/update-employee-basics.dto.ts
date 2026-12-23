import { IsDate, isISO8601, IsMongoId, IsOptional, IsUUID } from 'class-validator';
import { Transform } from 'class-transformer';
import { HttpException, HttpStatus } from '@nestjs/common';

export class UpdateEmployeeBasicDto {
    @IsOptional()
    @IsMongoId()
    branch: string;

    @IsOptional()
    @IsMongoId()
    department: string;

    @IsOptional()
    @IsMongoId()
    designation: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "joinedOn" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    joinedOn: Date;

    @IsOptional()
    employeeId: string;

    @IsOptional()
    @IsUUID()
    reportingTo: string;

}
