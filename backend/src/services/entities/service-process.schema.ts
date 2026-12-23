import { Prop, Schema } from "@nestjs/mongoose";
import { Recurrence } from "libs/shared/src/model/schema/recurrence.schema";
import { SchemaTypes, Types } from "mongoose";
import { Collections } from "@app/shared";
import { ProcessAssignType } from "libs/shared/src/model/enum/process-assign-type.enum";
import { isUUID } from "class-validator";

@Schema()
export class CroBasedAssignTo {

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    cro: string;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    pro: string;

}

@Schema()
export class ServiceProcess {
    @Prop({ validate: { validator: (v: any) => v == null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    assignTo: string;

    @Prop({ enum: ProcessAssignType, default: ProcessAssignType.direct })
    assignType: string;

    @Prop({ type: [CroBasedAssignTo] })
    croBasedAssignTo: [CroBasedAssignTo];

    @Prop({ required: true })
    dueAt: Recurrence;

    @Prop({ required: true })
    name: string;
}