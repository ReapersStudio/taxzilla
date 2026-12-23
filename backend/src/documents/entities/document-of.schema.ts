import { Prop, Schema } from "@nestjs/mongoose";
import { Types } from "mongoose";
import { DocOfEntity } from "libs/shared/src/model/enum/docs.enum";

@Schema({ _id: false })
export class DocumentOf {
    
    @Prop({ enum: DocOfEntity })
    entity: string;

    @Prop()
    id: Types.ObjectId;

    @Prop()
    childId?: Types.ObjectId;

}