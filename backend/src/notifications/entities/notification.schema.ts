import { Collections } from "@app/shared";
import { Prop, Schema, SchemaFactory } from "@nestjs/mongoose";
import { SchemaTypes, Types } from "mongoose";
import { NotificationModule } from "libs/shared/src/model/enum/notification-module.enum";
import { isUUID } from "class-validator";

@Schema({ _id: false })
export class NotificationSentInfo {
    @Prop()
    isSent: boolean;

    @Prop()
    sentAt: Date;

    @Prop()
    success: number;

    @Prop()
    failure: number;
}

@Schema({ _id: false })
export class NotificationReadInfo {
    @Prop({ default: false })
    isRead: boolean;

    @Prop()
    readAt: Date;
}


@Schema({ collection: Collections.notifications, timestamps: true })
export class Notification {

    @Prop({ type: SchemaTypes.ObjectId, auto: true })
    _id: Types.ObjectId;

    @Prop({ required: true, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    uid: string;

    @Prop({ required: true })
    title: string;

    @Prop({ required: true })
    body: string;

    @Prop({ required: true, enum: NotificationModule, default: NotificationModule.general })
    module: string;

    @Prop()
    channelId: string;

    @Prop({ required: true, default: 'FLUTTER_NOTIFICATION_CLICK' })
    clickAction: string;

    @Prop({ type: SchemaTypes.Mixed })
    data: any;

    @Prop({ required: true, default: Date.now })
    deliverAt: Date;

    @Prop()
    event: string;

    @Prop()
    image: string;

    @Prop({ type: [String] })
    messageIds: string[];

    @Prop({ type: NotificationReadInfo, default: new NotificationReadInfo() })
    read: NotificationReadInfo;

    @Prop({ type: NotificationSentInfo })
    sent: NotificationSentInfo;
}


export const NotificationSchema = SchemaFactory.createForClass(Notification);