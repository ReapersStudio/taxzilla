import { Transform } from "class-transformer";
import { IsBoolean, IsNotEmpty, IsOptional, IsString } from "class-validator";

export default class UpdateEmployeePermissionDto {

    @IsNotEmpty()
    @IsBoolean()
    // @Transform(({ value }) => value === 'true' ? true : value === 'false' ? false : undefined)
    isEnabled?: boolean;

    @IsNotEmpty()
    @IsString()
    permission: string;

}