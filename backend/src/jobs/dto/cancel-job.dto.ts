import { IsNotEmpty, IsMongoId } from "class-validator";

export class CancelJobDto {
    /**
     * The ID of the job to be canceled.
     */
    @IsNotEmpty()
    @IsMongoId()
    jobId: string;

    /**
     * The reason for canceling the job.
     */
    @IsNotEmpty()
    reason: string;

}
