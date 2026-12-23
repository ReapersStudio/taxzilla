import { Transform, TransformFnParams } from "class-transformer";
import { IsString, MinLength, Matches } from "class-validator";

export class ResetPasswordDto {

    @IsString({ message: 'Password must be a string' })
    @MinLength(8, { message: 'Password must be at least 8 characters long' })
    @Transform(({ value }: TransformFnParams) => value?.trim())
    @Matches(/(?=.*\d)(?=.*[a-z])(?=.*[A-Z])(?=.*\W)/, {
        message:
            'Password must contain at least 1 number, 1 lowercase letter, 1 uppercase letter, and 1 special character',
    })
    password: string;

}