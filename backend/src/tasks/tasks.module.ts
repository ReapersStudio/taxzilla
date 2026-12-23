import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections, WSAuthnGuard } from '@app/shared';
import { EmployeesModule } from 'src/employees/employees.module';
import { ConnectionService } from './service/connection.service';
import { ConnectionSchema } from '@app/shared/model/schema/connection.schema';
import { APP_GUARD } from '@nestjs/core';
import { ConfigsModule } from 'src/configs/configs.module';
import { TaskSchema } from './entities/task.schema';
import { TasksGateway } from './gateway/tasks.gateway';
import { UserModule } from 'src/users/user.module';
import { TasksService } from './service/tasks.service';
import { TasksController } from './controller/tasks.controller';



@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.connections, schema: ConnectionSchema },
      { name: Collections.tasks, schema: TaskSchema },
    ]),
    ConfigsModule,
    EmployeesModule,
    UserModule,
  ],
  providers: [TasksGateway, ConnectionService, TasksService,
    {
      provide: APP_GUARD,
      useClass: WSAuthnGuard,
    }
  ],
  controllers: [TasksController],
  exports: [TasksService]
})
export class TasksModule { }