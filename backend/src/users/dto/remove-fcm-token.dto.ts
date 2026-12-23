import { IsNotEmpty } from "class-validator";

export class RemoveFcmTokenDto {
    
    @IsNotEmpty()
    fcmToken: string;

}