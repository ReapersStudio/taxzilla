import { IsEmail, IsNotEmpty, ValidateNested } from "class-validator";
import { Address } from "libs/shared/src/model/schema/address.schema";
import { ContactNumber } from "libs/shared/src/model/schema/contact-number.schema";
import { Type } from "class-transformer";

export class CreateBranchDto {

    @IsNotEmpty()
    name: string;

    @IsNotEmpty()
    @ValidateNested()
    @Type(() => Address)
    address: Address;

    @IsNotEmpty()
    @ValidateNested()
    @Type(() => ContactNumber)
    contactNumbers: [ContactNumber]
    
    @IsEmail()
    email: string;

    @IsNotEmpty()
    description: string;
}
