import { NotificationModule } from "@app/shared/model/enum/notification-module.enum";
import { IsDate, IsEnum, IsNotEmpty, IsOptional, IsUUID } from "class-validator";

export class CreateNotificationDto {

    @IsOptional()
    body: string;

    @IsOptional()
    channelId: string;

    @IsOptional()
    data: any;

    @IsOptional()
    @IsDate()
    deliverAt: Date;

    @IsOptional()
    event: string;

    @IsOptional()
    image: string;

    @IsNotEmpty()
    @IsEnum(NotificationModule)
    module: string;

    @IsNotEmpty()
    title: string;

    @IsNotEmpty()
    @IsUUID()
    uid: string;

}
