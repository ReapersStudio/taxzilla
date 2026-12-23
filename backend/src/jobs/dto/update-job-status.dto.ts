import { JobStatus } from "@app/shared/model/enum/job-status.enum";
import { IsMongoId, IsNotEmpty, IsOptional, ValidateIf } from "class-validator";

export class UpdateJobStatusDto {

    @IsOptional()
    @IsMongoId()
    id: string;

    @IsNotEmpty()
    status: string;

    @ValidateIf((o) => o.status === JobStatus.cancelled)
    @IsNotEmpty()
    reason: string;

}