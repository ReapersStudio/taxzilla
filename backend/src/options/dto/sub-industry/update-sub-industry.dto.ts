import { PartialType } from '@nestjs/mapped-types';
import { CreateSubIndustryDto } from './create-sub-industry.dto';

export class UpdateSubIndustryDto extends PartialType(CreateSubIndustryDto) {}
