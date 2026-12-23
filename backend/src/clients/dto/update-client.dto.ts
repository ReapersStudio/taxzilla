import { IsOptional, IsUUID } from 'class-validator';

export class UpdateClientDto {

    @IsOptional()
    @IsUUID()
    cro: string;

    @IsOptional()
    @IsUUID()
    agent: string;

    @IsOptional()
    @IsUUID()
    referredBy: string;

}
