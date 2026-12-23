import { Prop, Schema } from "@nestjs/mongoose";


@Schema({ _id: false })
export class AgentPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createAgent: boolean;

    @Prop({ required: true, default: false })
    viewAgents: boolean;

    @Prop({ required: true, default: false })
    editAgent: boolean;

    @Prop({ required: true, default: false })
    deactivateAgent: boolean;

    @Prop({ required: true, default: false })
    activateAgent: boolean;
}


@Schema({ _id: false })
export class VendorPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createVendor: boolean;

    @Prop({ required: true, default: false })
    viewVendors: boolean;

    @Prop({ required: true, default: false })
    editVendor: boolean;

    @Prop({ required: true, default: false })
    deactivateVendor: boolean;

    @Prop({ required: true, default: false })
    activateVendor: boolean;
}


@Schema({ _id: false })
export default class ExternalPermission {

    @Prop({ required: true, type: AgentPermission, default: new AgentPermission() })
    agent: AgentPermission;

    @Prop({ required: true, type: VendorPermission, default: new VendorPermission() })
    vendor: VendorPermission;

}