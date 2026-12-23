import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { Client } from 'src/clients/entities/client.schema';
import { isUUID } from 'class-validator';

export type AccountAccessDocument = HydratedDocument<AccountAccess>;

@Schema({ collection: Collections.accountAccess, timestamps: true, versionKey: false })
export class AccountAccess {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.clients })
  ownedBy: string;

  @Prop({ type: [String], validate: { validator: (v: string[]) => v.every(uuid => isUUID(uuid)), message: 'Invalid user ID.' }, ref: Collections.clients })
  members: string[];
}

export const AccountAccessSchema = SchemaFactory.createForClass(AccountAccess);