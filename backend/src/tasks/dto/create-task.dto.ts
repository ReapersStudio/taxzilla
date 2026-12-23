import { TaskRepeatType, Recurrence, RepeatType } from "@app/shared";
import { HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsMongoId, IsOptional, isISO8601, IsDate, IsEnum, ValidateNested, IsUUID, IsNotEmpty, IsString, IsArray } from "class-validator";
import { TaskStatus } from "../enum/task-status.enum";

export class CreateTaskDto {

    @IsOptional()
    @IsArray()
    @IsUUID(4, {each: true})
    assignedTo: string[];

    @IsOptional()
    @IsMongoId()
    branch: string;

    @IsOptional()
    @IsUUID()
    createdBy: string;

    @IsOptional()
    @IsMongoId()
    createdFrom: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "dueDate" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    dueAt: Date = new Date();

    @IsOptional()
    dueRecurrence: Recurrence;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "endAt" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    endAt: Date;

    @IsNotEmpty()
    name: string;

    @IsOptional()
    @IsMongoId()
    parent: string;

    @IsOptional()
    @ValidateNested()
    @Type(() => Recurrence)
    recurrence: Recurrence;

    @IsNotEmpty()
    @IsEnum(TaskRepeatType)
    repeatType: string;

    @IsOptional()
    @IsUUID()
    reportingTo: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "startAt" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    startAt: Date;

    @IsOptional()
    status: string = TaskStatus.incomplete;

}