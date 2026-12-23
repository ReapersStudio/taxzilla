import { Collections } from "@app/shared";
import { UserAppInstance } from "../entities/user-app-instance.schema";
import { Injectable } from "@nestjs/common";
import { InjectModel } from "@nestjs/mongoose";
import { Model, Types } from "mongoose";
import { AddFcmTokenDto } from "../dto/add-fcm-token.dto";
import { RemoveFcmTokenDto } from "../dto/remove-fcm-token.dto";

@Injectable()
export class UserAppInstanceService {

    constructor(
        @InjectModel(Collections.usersAppInstance) private readonly userAppInstanceModel: Model<UserAppInstance>,
    ) { }

    async addFcmToken(id: string, addFcmTokenDto: AddFcmTokenDto): Promise<UserAppInstance | null> {

        let userAppInstance = await this.userAppInstanceModel.findOne({ _id: id });


        if (userAppInstance == null) {
            userAppInstance = new this.userAppInstanceModel();
            userAppInstance._id = id;

            userAppInstance.instances.push({
                deviceId: addFcmTokenDto.deviceId,
                fcmToken: addFcmTokenDto.fcmToken,
                platform: addFcmTokenDto.platform,
                isActive: true,
            });

            await userAppInstance.save();
        } else {

            userAppInstance = await this.userAppInstanceModel.findOneAndUpdate({ _id: id, 'instances.fcmToken': { $ne: addFcmTokenDto.fcmToken } }, {
                $addToSet: {
                    instances: {
                        deviceId: addFcmTokenDto.deviceId,
                        fcmToken: addFcmTokenDto.fcmToken,
                        platform: addFcmTokenDto.platform,
                        isActive: true,
                    }
                },
                $setOnInsert: {
                    _id: id,
                }
            }, { new: true });

        }


        return userAppInstance;
    }


    async removeFcmToken(id: string, removeFcmTokenDto: RemoveFcmTokenDto): Promise<UserAppInstance | null> {

        let userAppInstance = await this.userAppInstanceModel.findOneAndUpdate({ _id: id }, {
            $pull: {
                instances: {
                    fcmToken: removeFcmTokenDto.fcmToken,
                }
            }
        }, { new: true });

        return userAppInstance;
    }


    async findOne(id: string): Promise<UserAppInstance | null> {
        return await this.userAppInstanceModel.findOne({ _id: id });
    }

}