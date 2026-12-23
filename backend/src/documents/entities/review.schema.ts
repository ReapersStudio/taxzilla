import { Prop, Schema } from "@nestjs/mongoose";
import { SchemaTypes, Types } from "mongoose";
import { ReviewStatus } from "libs/shared/src/model/enum/review-status.enum";
import { isUUID } from "class-validator";

@Schema({ _id: false })
export class Review {

    @Prop({ default: ReviewStatus.pending, enum: ReviewStatus })
    status: string;

    @Prop()
    reason: string;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' } })
    reviewedBy: string;

}