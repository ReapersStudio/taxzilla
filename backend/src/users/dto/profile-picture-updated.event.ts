import { Types } from "mongoose";
import { User } from "../entities/user.schema";

export class ProfilePictureUpdatedEvent {

       user: User;

       oldProfilePicture: string;

}