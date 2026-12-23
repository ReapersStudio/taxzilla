import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { Employee } from '../../employees/entities/employee.schema';
import { Enquiry } from 'src/enquiries/entities/enquiry.schema';
import { isUUID } from 'class-validator';

export type EnquiryLogDocument = HydratedDocument<EnquiryLog>;


@Schema({
    collection: Collections.enquiryLogs,
    versionKey: false
})
export class EnquiryLog {

    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.employees })
    byEmployee: string;

    @Prop({ required: true, type: SchemaTypes.ObjectId, ref: Collections.enquiries })
    enquiry: Enquiry;

    @Prop()
    event: string;

    @Prop()
    isAuto: boolean;

    @Prop()
    message: string;

    @Prop({ default: Date.now })
    occuredAt: Date;

}

export const EnquiryLogSchema = SchemaFactory.createForClass(EnquiryLog);

