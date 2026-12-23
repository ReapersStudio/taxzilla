import { Prop, Schema } from "@nestjs/mongoose";


@Schema({ _id: false })
export class EnquiryPermission {
    @Prop({ required: true, default: false })
    access: boolean;

    @Prop({ required: true, default: false })
    createEnquiry: boolean;

    @Prop({ required: true, default: false })
    viewAllEnquiries: boolean;

    @Prop({ required: true, default: false })
    viewOwnEnquiries: boolean;

    @Prop({ required: true, default: false })
    editAllEnquiries: boolean;

    @Prop({ required: true, default: false })
    editOwnEnquiries: boolean;

    @Prop({ required: true, default: false })
    assignEmployee: boolean;

    @Prop({ required: true, default: false })
    deactivateEnquiry: boolean;

    @Prop({ required: true, default: false })
    activateEnquiry: boolean;
}



@Schema({ _id: false })
export default class SalesPermission {

    @Prop({ required: true, type: EnquiryPermission, default: new EnquiryPermission() })
    enquiry: EnquiryPermission;

}