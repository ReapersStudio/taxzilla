import { Collections } from "@app/shared";
import { Prop, Schema } from "@nestjs/mongoose";
import { isUUID } from "class-validator";
import { SchemaTypes } from "mongoose";
import { PopulatedUser, User } from "src/users/entities/user.schema";

@Schema({ _id: false })
export class Note {
    @Prop({ required: true, auto: true })
    note: string;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    by: string;

    @Prop({ default: false })
    isAuto: boolean;

    @Prop({ required: true, default: Date.now })
    on?: Date;

    @Prop({ type: SchemaTypes.Mixed })
    data?: any;
}


export type BasicPopulatedNote = Omit<Note, 'by'> & {
    by: User,
};

export type UserPopulatedNote = Omit<Note, 'by'> & {
    by: PopulatedUser,
};