import { Prop, Schema } from '@nestjs/mongoose';
import { Transform, TransformFnParams } from 'class-transformer';
import { IsNotEmpty, IsOptional } from 'class-validator';

@Schema({ _id: false })
export class PersonName {

  @IsNotEmpty()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop()
  first: string;

  @IsOptional()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop({ default: '' })
  middle: string;

  @IsOptional()
  @Transform(({ value }: TransformFnParams) => value?.trim())
  @Prop({ default: '' })
  last: string;

}