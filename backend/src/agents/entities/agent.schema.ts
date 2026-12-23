import { Collections } from '@app/shared';
import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';

export type AgentDocument = HydratedDocument<Agent>;

@Schema({ collection: Collections.agents, timestamps: true, versionKey: false })
export class Agent {
  @Prop({ type: String, validate: { validator: (v: any) => isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  _id: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  user: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
  branch: Types.ObjectId;

  @Prop({ default: true })
  isActive: boolean;
}

export const AgentsSchema = SchemaFactory.createForClass(Agent);