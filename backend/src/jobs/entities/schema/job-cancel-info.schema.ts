import { Collections } from "@app/shared";
import { Prop, Schema } from "@nestjs/mongoose";
import { isUUID } from "class-validator";

@Schema({ _id: false })
export class JobCancelInfo {

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    cancelledBy: string;

    @Prop({ type: Date })
    cancelledAt: Date;

    @Prop()
    isCancelled: boolean;

    @Prop({ type: String })
    reason: string;

}

