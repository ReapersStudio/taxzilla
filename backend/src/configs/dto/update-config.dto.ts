import { IsOptional, ValidateNested } from "class-validator";
import { DesignationRoleConfig } from "../entities/role-config.schema";

export class UpdateConfigDto {

    @IsOptional()
    quoteOfTheDay: string;

    @IsOptional()
    enquiriesPrefix: string;

    @IsOptional()
    jobsPrefix: string;

    @IsOptional()
    tasksPrefix: string;

}