import { Collections } from "@app/shared";
import { Prop, Schema } from "@nestjs/mongoose";
import { isUUID } from "class-validator";
import { SchemaTypes, Types } from "mongoose";

@Schema({ _id: false })
export class CompliantServices {

    @Prop({
        type: [SchemaTypes.ObjectId],
        ref: Collections.services
    })
    services: Types.ObjectId[];

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    updatedBy: string;

    @Prop()
    updatedOn: Date;

}