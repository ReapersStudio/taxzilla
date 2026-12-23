import { IsNotEmpty, IsString } from 'class-validator';

export class ResolveUsernameDto {
  @IsNotEmpty()
  @IsString()
  identifier: string;
}
