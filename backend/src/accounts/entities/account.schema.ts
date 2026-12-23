import { Prop, Schema, SchemaFactory } from '@nestjs/mongoose';
import { IsEmail, IsEnum, isUUID } from 'class-validator';
import { HydratedDocument, SchemaTypes, Types } from 'mongoose';
import { Collections } from '@app/shared';
import { AccountType } from 'libs/shared/src/model/enum/account-type.enum';
import { EntityType } from 'libs/shared/src/model/enum/entity-type.enum';
import { ContactNumber } from 'libs/shared/src/model/schema/contact-number.schema';
import { Industry } from 'src/options/entities/industry.schema';
import { SubIndustry } from 'src/options/entities/sub-industry.schema';
import { ManagedBy } from 'libs/shared/src/model/enum/managed-by.enum';
import { CoreBusiness } from 'libs/shared/src/model/enum/core-business.enum';

export type AccountDocument = HydratedDocument<Account>;


@Schema({ collection: Collections.accounts, timestamps: true, versionKey: false })
export class Account {
  @Prop({ type: SchemaTypes.ObjectId, auto: true })
  _id: Types.ObjectId;

  @Prop({ required: true })
  name: string;

  @Prop()
  @IsEmail()
  primaryEmail: string;

  @Prop({ type: [ContactNumber] })
  contactNumbers: ContactNumber[];

  @Prop({ type: [String], enum: [CoreBusiness.manufacturer, CoreBusiness.trader, CoreBusiness.serviceProvider], default: [] })
  coreBusiness: string[];

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  createdBy: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.branches })
  branch: Types.ObjectId;

  @Prop()
  picture: string;

  @Prop({ required: true, default: AccountType.individual, enum: AccountType })
  @IsEnum(AccountType)
  accountType: string;

  @Prop({ required: true, default: EntityType.individual, enum: EntityType })
  @IsEnum(EntityType)
  entityType: string;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.optionsIndustries })
  industry: Industry;

  @Prop({ type: SchemaTypes.ObjectId, ref: Collections.optionsSubIndustries })
  subIndustry: SubIndustry;

  @Prop()
  cinNo: string;

  @Prop()
  aadharNo: number;

  @Prop()
  panNo: string;

  @Prop()
  incorporationDate: Date;

  @Prop()
  employeeCount: number;

  @Prop()
  turnOver: number;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  updatedBy: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  cro: string;

  @Prop({ type: String, validate: { validator: (v: any) => v === null || isUUID(v), message: 'Invalid user ID.' }, ref: Collections.users })
  agent: string;

  @Prop({ default: ManagedBy.taxzilla, enum: ManagedBy })
  managedBy: string;

  @Prop({})
  managedUntil: Date;

  @Prop({ default: true })
  isActive: boolean;

}

export const AccountSchema = SchemaFactory.createForClass(Account);
