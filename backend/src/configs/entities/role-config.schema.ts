import { Collections } from "@app/shared";
import { Prop, Schema } from "@nestjs/mongoose";
import { IsMongoId, IsOptional } from "class-validator";
import { SchemaTypes, Types } from "mongoose";

@Schema({ _id: false })
export class DesignationRoleConfig {

    @IsOptional()
    @IsMongoId()
    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.designations })
    accounts: Types.ObjectId;

    @IsOptional()
    @IsMongoId()
    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.designations })
    admin: Types.ObjectId;

    @IsOptional()
    @IsMongoId()
    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.designations })
    cro: Types.ObjectId;

    @IsOptional()
    @IsMongoId()
    @Prop({ type: SchemaTypes.ObjectId, ref: Collections.designations })
    pro: Types.ObjectId;

}
