import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { EventItemProcessStatus, EventStatus } from '../../enum/event-status.enum';
import { isUUID } from 'class-validator';

export type MigrateCROEventDocument = HydratedDocument<MigrateCROEvent>;

@Schema()
export class EventData {

    @Prop({ type: String })
    _id: string;

    @Prop({ enum: EventItemProcessStatus, default: EventItemProcessStatus.pending })
    status: string;

    @Prop()
    errorLog: string;

    @Prop({ default: Date.now })
    processStarted: Date;
}


@Schema({ _id: false })
export class MigrateCROData {
    @Prop({ type: [EventData], default: undefined })
    accounts?: EventData[];

    @Prop({ type: [EventData], default: undefined })
    clients?: EventData[];

    @Prop({ type: [EventData], default: undefined })
    enquiries?: EventData[];

    @Prop({ type: [EventData], default: undefined })
    jobs?: EventData[];

    @Prop({ type: [EventData], default: undefined })
    serviceProcess?: EventData[];

    @Prop({ type: [EventData], default: undefined })
    tasks?: EventData[];

    @Prop({ type: String })
    newCRO: string;

    @Prop({ type: String })
    oldCRO: string;
}


@Schema({ collection: Collections.eventsMigrateCRO, timestamps: true })
export class MigrateCROEvent {
    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ type: MigrateCROData })
    data: MigrateCROData;

    @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' } })
    migratedBy: string;

    @Prop({ enum: EventStatus, default: EventStatus.triggered })
    status: string;
}

export const MigrateCROEventSchema = SchemaFactory.createForClass(MigrateCROEvent);