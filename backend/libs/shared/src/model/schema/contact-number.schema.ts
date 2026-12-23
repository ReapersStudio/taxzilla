import { Prop, Schema } from '@nestjs/mongoose';
import { Transform } from 'class-transformer';
import { IsNotEmpty, IsNumber, IsInt, Min, Max, IsBoolean } from 'class-validator';
import { IsValidContactNumber } from '@app/shared/validators';

const nonDigitRegexp = /\D+/g;

function parseNumericValue(value: unknown): unknown {
  if (value === null || value === undefined || value === '') {
    return value;
  }

  if (typeof value === 'number') {
    return value;
  }

  if (typeof value === 'bigint') {
    return Number(value);
  }

  if (typeof value === 'string') {
    const digits = value.trim().replace(nonDigitRegexp, '');
    return digits ? Number(digits) : value;
  }

  return value;
}

function parseBooleanValue(value: unknown): unknown {
  if (value === null || value === undefined || value === '') {
    return false;
  }

  if (typeof value === 'boolean') {
    return value;
  }

  if (typeof value === 'number') {
    if (value === 1) return true;
    if (value === 0) return false;
    return value;
  }

  if (typeof value === 'string') {
    const normalized = value.trim().toLowerCase();
    if (['true', '1', 'yes'].includes(normalized)) return true;
    if (['false', '0', 'no'].includes(normalized)) return false;
  }

  return value;
}

@Schema({ _id: false })
export class ContactNumber {
  @Prop({ required: true })
  @IsNotEmpty()
  @Transform(({ value }) => parseNumericValue(value))
  @IsNumber()
  countryCode!: number;

  @Prop({ required: true })
  @IsNotEmpty()
  @Transform(({ value }) => parseNumericValue(value))
  @IsInt()
  @Min(1000, { message: 'Invalid phone number' })
  @Max(99999999999999999999, { message: 'Invalid phone number' })
  @IsValidContactNumber('countryCode', { message: 'Invalid phone number' })
  number!: bigint;

  @Prop({ default: false })
  @Transform(({ value }) => parseBooleanValue(value))
  @IsNotEmpty()
  @IsBoolean()
  isPrimary: boolean = false;

  @Prop({ default: false })
  @Transform(({ value }) => parseBooleanValue(value))
  @IsNotEmpty()
  @IsBoolean()
  isWhatsApp: boolean = false;
}
