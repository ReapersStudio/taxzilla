import { SortOrder } from "@app/shared";
import { BadRequestException, HttpException, HttpStatus } from "@nestjs/common";
import { Transform, Type } from "class-transformer";
import { IsArray, IsDate, IsEnum, IsInt, isISO8601, IsMongoId, IsOptional, IsString, IsUUID } from "class-validator";


export enum TaskSortBy {
    name = 'name',
    createdAt = 'createdAt',
    updatedAt = 'updatedAt',
    dueAt = 'dueAt',
    status = 'status',
    assignedTo = 'assignedTo.name.first',
    reportingTo = 'reportingTo.name.first',
    taskId = 'taskId',
}


export class GetTasksDto {

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    assignedTo: string[];

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    account: string[];

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "dueAtFrom" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    dueAtFrom?: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new BadRequestException(`Property "dueAtTo" should be a valid ISO8601 date string.`);
        }
        return new Date(value);
    })
    @IsDate()
    dueAtTo?: Date;

    @IsOptional()
    @IsArray()
    @IsUUID(4, { each: true })
    @Type(() => String)
    reportingTo: string[];

    @IsOptional()
    @IsMongoId()
    parent: string;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "startBefore" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    startBefore: Date;

    @IsOptional()
    @Transform(({ value }) => {
        if (value == null || value == undefined) return null;

        const isValidDate = isISO8601(value, { strict: true, strictSeparator: true });
        if (!isValidDate) {
            throw new HttpException(`Property "endBefore" should be a valid ISO8601 date string.`, HttpStatus.BAD_REQUEST);
        }
        return new Date(value);
    })
    @IsDate()
    endBefore: Date;

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    @Type(() => String)
    service: string[];

    @IsOptional()
    @IsArray()
    @IsString({ each: true })
    @Type(() => String)
    status: string[];

    @IsOptional()
    taskId: string;

    @IsOptional()
    @IsUUID()
    userId: string;

    @IsOptional()
    isActive: boolean;

    @IsOptional()
    @IsEnum(TaskSortBy)
    sortBy: string = TaskSortBy.dueAt;

    @IsOptional()
    @IsEnum(SortOrder)
    sortOrder: string = SortOrder.desc;

    @IsOptional()
    @Type(() => Number)
    @IsInt()
    page: number;

    @IsOptional()
    @Type(() => Number)
    @IsInt()
    limit: number;

}