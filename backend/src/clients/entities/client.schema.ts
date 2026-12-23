import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { ManagedBy } from 'libs/shared/src/model/enum/managed-by.enum';
import { User } from 'src/users/entities/user.schema';
import { isUUID } from 'class-validator';

export type ClientDocument = HydratedDocument<Client>;

@Schema({ collection: Collections.clients, timestamps: true, versionKey: false })
export class Client {
  @Prop({ type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  _id: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  agent: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
  branch: Types.ObjectId;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  cro: string;

  @Prop({ default: true })
  isActive: boolean;

  @Prop({ enum: ManagedBy, default: ManagedBy.taxzilla })
  managedBy: string;

  @Prop()
  managedUntil: Date;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  referredBy: string;

  @Prop({ type: String, required: true, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  user: string;

}

export type PopulatedClient = Omit<Client, 'agent' | 'createdBy' | 'cro' | 'referredBy' | 'user'> & {
  agent?: User;
  createdBy?: User;
  cro?: User;
  referredBy?: User;
  user: User;
}

export const ClientSchema = SchemaFactory.createForClass(Client);