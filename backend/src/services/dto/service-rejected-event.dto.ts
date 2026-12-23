import { Service } from "../entities/service.schema";
import { Types } from "mongoose";

export class ServiceRejectedEventDto {
    service: Service;
    replaceWith: Types.ObjectId;
}