import { Module } from '@nestjs/common';
import { AuthService } from './service/auth.service';
import { AuthController } from './controller/auth.controller';
import { ConfigModule } from '@nestjs/config';
import { S3Module } from '@app/s3';
import { CognitoModule } from '@app/cognito';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { UserModule } from 'src/users/user.module';
import { UserSchema } from 'src/users/entities/user.schema';

@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
    }),
    MongooseModule.forFeature([
      { name: Collections.users, schema: UserSchema },
    ]),
    CognitoModule,
    S3Module,
    UserModule,
  ],
  controllers: [AuthController],
  exports: [AuthService],
  providers: [AuthService],
})
export class AuthModule { }