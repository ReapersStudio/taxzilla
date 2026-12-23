import { Module, forwardRef } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { MongooseModule } from '@nestjs/mongoose';
import { AuthnGuard, Collections } from '@app/shared';
import { UserAppInstanceSchema } from './entities/user-app-instance.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { UserService } from './service/user.service';
import { UserController } from './controller/user.controller';
import { UserAppInstanceService } from './service/user-app-instance.service';
import { NotificationsModule } from 'src/notifications/notifications.module';
import { S3Module } from '@app/s3';
import { CognitoModule } from '@app/cognito';
import { SesModule, SESService } from '@app/ses';
import { SNSService } from '@app/sns';
import { UserSchema } from './entities/user.schema';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
    }),
    MongooseModule.forFeature([
      { name: Collections.users, schema: UserSchema },
      { name: Collections.usersAppInstance, schema: UserAppInstanceSchema },
    ]),
    forwardRef(() => CognitoModule),
    forwardRef(() => EmployeesModule),
    forwardRef(() => NotificationsModule),
    forwardRef(() => S3Module),
    SesModule,
  ],
  controllers: [UserController],
  exports: [UserService, UserAppInstanceService],
  providers: [AuthnGuard, SESService, SNSService, UserService, UserAppInstanceService],
})
export class UserModule { }
