import { IsMongoId, IsNotEmpty, IsOptional, ValidateIf } from "class-validator";
import { TaskStatus } from "../enum/task-status.enum";

export class UpdateTaskStatusDto {

    @IsOptional()
    @IsMongoId()
    id: string;

    @IsNotEmpty()
    status: string;

    @ValidateIf((o) => o.status === TaskStatus.cancelled)
    @IsNotEmpty()
    reason: string;


}