import { Prop, Schema } from "@nestjs/mongoose";


@Schema({ _id: false })
export class ServicePermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createService: boolean;

    @Prop({ required: true, default: false })
    viewServices: boolean;

    @Prop({ required: true, default: false })
    editService: boolean;

    @Prop({ required: true, default: false })
    approveService: boolean;

    @Prop({ required: true, default: false })
    deactivateService: boolean;

    @Prop({ required: true, default: false })
    activateService: boolean;
}


@Schema({ _id: false })
export class VerticalPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createVertical: boolean;

    @Prop({ required: true, default: false })
    viewVerticals: boolean;

    @Prop({ required: true, default: false })
    editVertical: boolean;

    @Prop({ required: true, default: false })
    deactivateVertical: boolean;

    @Prop({ required: true, default: false })
    activateVertical: boolean;
}

@Schema({ _id: false })
export default class ServicesPermission {

    @Prop({ required: true, type: ServicePermission })
    service: ServicePermission;

    @Prop({ required: true, type: VerticalPermission })
    vertical: VerticalPermission;

}