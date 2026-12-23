import { HttpException, HttpStatus } from '@nestjs/common';
import { Transform, TransformFnParams } from 'class-transformer';
import { IsArray, IsBoolean, IsDate, IsEnum, IsMongoId, IsOptional, IsUUID } from 'class-validator';
import { JobStatus } from '@app/shared/model/enum/job-status.enum';

function toOptionalDate({ value }: TransformFnParams): Date | undefined {
  if (value === undefined || value === null || value === '') return undefined;
  if (value instanceof Date) return value;

  const parsed = new Date(value);
  const isValid = !Number.isNaN(parsed.getTime());
  if (!isValid) {
    throw new HttpException('Date must be a valid ISO 8601 string.', HttpStatus.BAD_REQUEST);
  }
  return parsed;
}

function toOptionalBoolean({ value }: TransformFnParams): boolean | undefined {
  if (value === undefined || value === null || value === '') return undefined;
  if (typeof value === 'boolean') return value;

  if (typeof value === 'string') {
    const lowered = value.trim().toLowerCase();
    if (['true', '1', 'yes', 'on'].includes(lowered)) return true;
    if (['false', '0', 'no', 'off'].includes(lowered)) return false;
  }

  throw new HttpException('Boolean value is invalid.', HttpStatus.BAD_REQUEST);
}

function toStringArray({ value }: TransformFnParams): string[] | undefined {
  if (value === undefined || value === null || value === '') return undefined;
  const arrayValue = Array.isArray(value) ? value : [value];
  return arrayValue
    .map((item) => (item === undefined || item === null ? undefined : String(item).trim()))
    .filter((item): item is string => !!item);
}

function toStatusArray(params: TransformFnParams): JobStatus[] | undefined {
  const values = toStringArray(params);
  return values?.map((status) => status.toUpperCase() as JobStatus);
}

export class JobsAnalyticsFilterDto {
  @IsOptional()
  @Transform(toOptionalDate)
  @IsDate()
  startDate?: Date;

  @IsOptional()
  @Transform(toOptionalDate)
  @IsDate()
  endDate?: Date;

  @IsOptional()
  @Transform(toOptionalBoolean)
  @IsBoolean()
  includeInactive?: boolean;

  @IsOptional()
  @Transform(toOptionalBoolean)
  @IsBoolean()
  includeCancelled?: boolean;

  @IsOptional()
  @Transform(toStringArray)
  @IsMongoId({ each: true })
  branchIds?: string[];

  @IsOptional()
  @Transform(toStringArray)
  @IsMongoId({ each: true })
  accountIds?: string[];

  @IsOptional()
  @Transform(toStringArray)
  @IsMongoId({ each: true })
  serviceIds?: string[];

  @IsOptional()
  @Transform(toStatusArray)
  @IsEnum(JobStatus, { each: true })
  @IsArray()
  statuses?: JobStatus[];
}

export class JobsAnalyticsEmployeeFilterDto extends JobsAnalyticsFilterDto {
  @IsOptional()
  @Transform(toStringArray)
  @IsUUID('4', { each: true })
  employeeIds?: string[];
}
