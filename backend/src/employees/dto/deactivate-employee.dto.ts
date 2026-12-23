import { IsNotEmpty, IsOptional, IsUUID } from "class-validator";

export class DeactivateEmployeeDto {

    @IsOptional()
    @IsUUID()
    migrateTo: string;

}