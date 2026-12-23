import { Prop, Schema } from "@nestjs/mongoose";

@Schema({ _id: false })
export class JobUpdateInfo {

    @Prop()
    billedAt: Date;

    @Prop()
    completedAt: Date;

    @Prop()
    cancelledAt: Date;

    @Prop()
    followedUpAt: Date;

    @Prop()
    historyAt: Date;

    @Prop()
    paymentAt: Date;

    @Prop()
    documentAt: Date;

}