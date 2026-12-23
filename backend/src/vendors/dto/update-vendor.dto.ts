import { PartialType } from '@nestjs/mapped-types';
import { CreateVendorDto } from './create-vendor.dto';
import { IsArray, IsMongoId, IsOptional } from 'class-validator';

export class UpdateVendorDto {

    @IsOptional()
    @IsArray()
    @IsMongoId({ each: true })
    vendorTypes: string[];

}
