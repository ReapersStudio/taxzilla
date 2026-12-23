import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { ServicesController } from './controller/services.controller';
import { ServicesService } from './service/services.service';
import { Service, ServiceSchema } from 'src/services/entities/service.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { Collections } from '@app/shared';


@Module({
  imports: [
    MongooseModule.forFeature([{ name: Collections.services, schema: ServiceSchema }]),
    EmployeesModule
  ],
  controllers: [ServicesController],
  exports: [ServicesService],
  providers: [ServicesService],
})
export class ServicesModule { }
