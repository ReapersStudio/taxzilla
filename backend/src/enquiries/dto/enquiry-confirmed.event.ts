import { Enquiry } from "../entities/enquiry.schema";


export class EnquiryConfirmedEvent {
    enquiry: Enquiry;

    confirmedBy: string;
}