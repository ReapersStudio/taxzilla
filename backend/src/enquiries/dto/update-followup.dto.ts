import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform } from "class-transformer";
import { IsDate, isISO8601, IsNotEmpty, IsString } from "class-validator";

export class UpdateFollowupDto {

    @IsNotEmpty()
    @IsString()
    reason: string;

    @IsNotEmpty()
    @Transform(({ value }) => {
        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "followup" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    followup: Date;

}