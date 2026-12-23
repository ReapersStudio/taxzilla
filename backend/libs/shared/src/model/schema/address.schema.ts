import { Prop, Schema } from '@nestjs/mongoose';
import { Transform, TransformFnParams } from 'class-transformer';
import { IsNotEmpty, IsNumber, IsOptional } from 'class-validator';

@Schema({ _id: false })
export class Address {
  
  @IsOptional()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  line1: string;
  
  @IsOptional()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  line2: string;
  
  @IsNotEmpty()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  doorNo: string;

  @IsOptional()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  floor: string;

  @IsOptional()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  landMark: string;

  @IsNotEmpty()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  district: string;

  @IsNotEmpty()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  state: string;

  @Prop()
  @IsNotEmpty()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  country: string;

  @Prop({ maxLength: 6, minLength: 6 })
  @IsNotEmpty()
  @IsNumber()
  pincode: number;
}