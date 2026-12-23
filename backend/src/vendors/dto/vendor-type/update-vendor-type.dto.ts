import { PartialType } from '@nestjs/mapped-types';
import { CreateVendorTypeDto } from './create-vendor-type.dto';

export class UpdateVendorTypeDto extends PartialType(CreateVendorTypeDto) {}
