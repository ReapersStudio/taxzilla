import { Prop, Schema, SchemaFactory, } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { AppPlatforms } from 'libs/shared/src/model/enum/app-platform.enum';
import { isUUID } from 'class-validator';

export type UserAppInstanceDocument = HydratedDocument<UserAppInstance>;

@Schema({ timestamps: true, _id: false })
export class AppInstance {
    @Prop({ required: true })
    fcmToken: string;

    @Prop({ enum: AppPlatforms })
    platform: string;

    @Prop()
    deviceId: string;

    @Prop({ default: true })
    isActive: boolean;
}

@Schema({ collection: Collections.usersAppInstance, timestamps: true, versionKey: false })
export class UserAppInstance {
    @Prop({ type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' } })
    _id: string;

    @Prop({ type: [AppInstance] })
    instances: AppInstance[];

    @Prop({ default: true })
    isActive: boolean;
}

export const UserAppInstanceSchema = SchemaFactory.createForClass(UserAppInstance);