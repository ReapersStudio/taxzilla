import { PartialType } from "@nestjs/swagger";
import { AddRequiredDocDto } from "./add-required-doc.dto";

export class UpdateRequiredDocDto extends PartialType(AddRequiredDocDto) { }
