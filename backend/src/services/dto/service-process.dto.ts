import { Recurrence } from "@app/shared";
import { ProcessAssignType } from "@app/shared/model/enum/process-assign-type.enum";
import { Type } from "class-transformer";
import { IsEnum, IsMongoId, IsNotEmpty, IsOptional, IsUUID, ValidateNested } from "class-validator";

export class ICroBasedAssignTo {

    @IsNotEmpty()
    @IsUUID()
    cro: string;

    @IsNotEmpty()
    @IsUUID()
    pro: string;

}

export class IServiceProcess {

    @IsOptional()
    @IsUUID()
    assignTo: string;

    @IsOptional()
    @IsEnum(ProcessAssignType)
    assignType: string;

    @IsOptional()
    @ValidateNested()
    @Type(() => ICroBasedAssignTo)
    croBasedAssignTo: [ICroBasedAssignTo];

    @IsNotEmpty()
    @ValidateNested()
    @Type(() => Recurrence)
    dueAt: Recurrence;

    @IsNotEmpty()
    name: string;
}