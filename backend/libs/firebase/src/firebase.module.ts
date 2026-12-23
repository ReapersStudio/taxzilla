import { Module } from '@nestjs/common';
import { FirebaseMessagingService } from './firebase.service';

@Module({
  providers: [FirebaseMessagingService],
  exports: [FirebaseMessagingService],
})
export class FirebaseModule {}

