import { IsMongoId, IsNotEmpty } from 'class-validator';

export class UpdateNotificationReadDto {

  @IsNotEmpty()
  @IsMongoId()
  notificationId: string;

  @IsNotEmpty()
  isRead: boolean;

}
