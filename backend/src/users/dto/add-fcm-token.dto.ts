import { AppPlatforms } from "@app/shared/model/enum/app-platform.enum";
import { IsEnum, IsNotEmpty, IsOptional } from "class-validator";

export class AddFcmTokenDto {
    
    @IsNotEmpty()
    fcmToken: string;

    @IsOptional()
    deviceId: string;

    @IsOptional()
    @IsEnum(AppPlatforms)
    platform: string;

}