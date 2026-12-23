import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type ConnectionDocument = HydratedDocument<Connection>;

@Schema({ collection: Collections.connections, timestamps: true, versionKey: false })
export class Connection {

    @Prop({ auto: true, type: SchemaTypes.ObjectId })
    _id: Types.ObjectId;

    @Prop({ required: true })
    socketId: string;

    @Prop({ required: true, type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
    connectedUser: string;

}

export const ConnectionSchema = SchemaFactory.createForClass(Connection);