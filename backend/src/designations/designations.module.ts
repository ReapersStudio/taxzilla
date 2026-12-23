import { Module, forwardRef } from '@nestjs/common';
import { DesignationsService } from './service/designations.service';
import { DesignationsController } from './controller/designations.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Designation, DesignationSchema } from './entities/designation.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { Collections } from '@app/shared';

@Module({
  imports: [
    forwardRef(() => EmployeesModule),
    MongooseModule.forFeature([{ name: Collections.designations, schema: DesignationSchema }])
  ],
  controllers: [DesignationsController],
  exports: [DesignationsService],
  providers: [DesignationsService],
})
export class DesignationsModule { }
