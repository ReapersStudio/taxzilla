import { PartialType } from "@nestjs/mapped-types";
import { AddCompliantJobDto } from "./add-compliant-job.dto";

export class UpdateCompliantJobDto extends PartialType(AddCompliantJobDto) { }