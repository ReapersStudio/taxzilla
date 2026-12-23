import { PartialType } from '@nestjs/mapped-types';
import { CreateEnquiryDto } from './create-enquiry.dto';
import { WorkPeriod } from '../entities/work-period.schema';
import { Type } from 'class-transformer';
import { IsOptional, ValidateNested } from 'class-validator';

export class UpdateEnquiryDto extends PartialType(CreateEnquiryDto) {

    @IsOptional()
    @ValidateNested()
    @Type(() => WorkPeriod)
    workPeriod: WorkPeriod;

}
