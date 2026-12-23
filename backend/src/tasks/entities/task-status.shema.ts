import { Prop, Schema } from "@nestjs/mongoose";
import { SchemaTypes, Types } from "mongoose";

@Schema()
export class TaskStatusConfig {

    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true })
    name: string;

    @Prop({ required: true, default: true })
    isActive: boolean;

    @Prop({ required: true, default: true })
    isMutable: boolean;

    @Prop()
    color: string;

}