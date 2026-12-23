import { forwardRef, Module } from '@nestjs/common';
import { NotificationsService } from './service/notifications.service';
import { NotificationsGateway } from './gateway/notifications.gateway';
import { Collections, WSAuthnGuard } from '@app/shared';
import { APP_GUARD } from '@nestjs/core';
import { ConnectionService } from 'src/tasks/service/connection.service';
import { MongooseModule } from '@nestjs/mongoose';
import { ConnectionSchema } from '@app/shared/model/schema/connection.schema';
import { ConfigsModule } from 'src/configs/configs.module';
import { UserModule } from 'src/users/user.module';
import { EmployeesModule } from 'src/employees/employees.module';
import { NotificationSchema } from './entities/notification.schema';
import { FirebaseModule } from '@app/firebase';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.connections, schema: ConnectionSchema },
      { name: Collections.notifications, schema: NotificationSchema }
    ]),
    forwardRef(() => UserModule),
    ConfigsModule,
    FirebaseModule,
    EmployeesModule
  ],
  providers: [
    NotificationsGateway, NotificationsService, ConnectionService,
    {
      provide: APP_GUARD,
      useClass: WSAuthnGuard,
    }
  ],
  exports: [NotificationsService],
})

export class NotificationsModule { }
