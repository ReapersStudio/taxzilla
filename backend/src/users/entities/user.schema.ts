import { Collections } from "@app/shared/constant";
import { Prop, Schema, SchemaFactory } from "@nestjs/mongoose";;
import { HydratedDocument, Types, SchemaTypes } from "mongoose";
import { IsEmail, IsEnum, isUUID } from "class-validator";
import { Address } from "libs/shared/src/model/schema/address.schema";
import { ContactNumber } from "libs/shared/src/model/schema/contact-number.schema";
import { PersonName } from "libs/shared/src/model/schema/name.schema";
import { RegistrationStatus } from "libs/shared/src/model/enum/registration-status.enum";
import { randomUUID } from "crypto";

export type UserDocument = HydratedDocument<User>;

@Schema({ collection: Collections.users, timestamps: true, versionKey: false })
export class User {
    @Prop({ default: () => randomUUID(), required: true, auto: false, validate: { validator: (v: any) => isUUID(v), message: "Invalid user ID." } })
    _id: string;

    @Prop({ type: Address })
    address: Address;

    @Prop({ type: ContactNumber })
    contactNumber: ContactNumber;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    createdBy: string;

    @Prop()
    dob: Date;

    @Prop()
    @IsEmail()
    email: string;

    @Prop()
    gender: string;

    @Prop({ default: false })
    isActive: boolean;

    @Prop({ default: false })
    isAgent: boolean;

    @Prop({ default: false })
    isClient: boolean;

    @Prop({ default: false })
    isEmployee: boolean;

    @Prop({ default: false })
    isVendor: boolean;

    @Prop({ default: false })
    isJobSeeker: boolean;

    @Prop()
    isEmailVerified: boolean;

    @Prop()
    isPhoneNumberVerified: boolean;

    @Prop({ required: true, type: PersonName })
    name: PersonName;

    @Prop()
    profilePicture: string;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    referredBy: string;

    @Prop({ required: true, default: RegistrationStatus.pending, enum: RegistrationStatus })
    registrationStatus: string;

}


export type PopulatedUser = Omit<User, 'createdBy' | 'referredBy'> & {
    createdBy: User,
    referredBy: User,
};

export const UserSchema = SchemaFactory.createForClass(User);