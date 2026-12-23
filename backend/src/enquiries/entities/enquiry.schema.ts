import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { IsEnum, isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { Account } from 'src/accounts/entities/account.schema';
import { Service } from 'src/services/entities/service.schema';
import { EnquiryStatus } from 'libs/shared/src/model/enum/enquiry-status.enum';
import { BasicPopulatedNote, Note } from 'libs/shared/src/model/schema/note.schema';
import { User } from 'src/users/entities/user.schema';
import { WorkPeriod } from './work-period.schema';

export type EnquiryDocument = HydratedDocument<Enquiry>;


@Schema({
    collection: Collections.enquiries,
    timestamps: true,
    versionKey: false,
})
export class Enquiry {

    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true, type: SchemaTypes.ObjectId, ref: Collections.accounts })
    account: Account;

    @Prop({ validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    agent: string;

    @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    assignedTo: string;

    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
    branch: Types.ObjectId;

    @Prop()
    cancelReason: string;

    @Prop()
    closedOn: Date;

    @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    createdBy: string ;

    @Prop({ required: true, default: Date.now })
    enquiredOn: Date;

    @Prop({ required: true, unique: true })
    enquiryId: string;

    @Prop({ default: Date.now })
    //TODO: change followup in camelCase
    followup: Date;

    @Prop({ type: SchemaTypes.ObjectId })
    jobId: Types.ObjectId;

    @Prop({ type: [Note] })
    notes: Note[];

    @Prop({ required: true, type: SchemaTypes.ObjectId, ref: Collections.services })
    service: Service;

    @Prop()
    serviceFor: string;

    @Prop()
    serviceRemark: string;

    @Prop({ required: true, default: EnquiryStatus.pending, enum: EnquiryStatus })
    @IsEnum(EnquiryStatus)
    status: string;

    @Prop({ type: WorkPeriod })
    workPeriod: WorkPeriod;

    @Prop({ default: true })
    isActive: boolean;

    @Prop()
    createdAt?: Date;
}

export type PopulatedEnquiry = Omit<Enquiry, 'account' | 'agent' | 'service' | 'createdBy' | 'assignedTo' | 'notes'> & {
    account: Account,
    agent: User,
    service: Service,
    createdBy: User,
    assignedTo: User,
    notes: BasicPopulatedNote[]
};

export const EnquirySchema = SchemaFactory.createForClass(Enquiry);

// Optimized compound indexes based on query patterns
EnquirySchema.index({
    isActive: 1,
    assignedTo: 1,
    status: 1,
    createdAt: -1
});

// Secondary compound index for account/service queries
EnquirySchema.index({
    account: 1,
    service: 1,
    assignedTo: 1,
    status: 1
})  

// Sparse index for optional fields
EnquirySchema.index({ jobId: 1 }, { sparse: true })
EnquirySchema.index({ branch: 1 }, { sparse: true })

// Index for date-based queries
EnquirySchema.index({
    enquiredOn: -1,
    followup: -1
})
