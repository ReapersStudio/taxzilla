import { Types } from "mongoose";

export class JobCreatedForEnquiryEvent {

    enquiryId: Types.ObjectId;

    jobId: Types.ObjectId;

}