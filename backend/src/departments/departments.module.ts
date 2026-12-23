import { Module, forwardRef } from '@nestjs/common';
import { DepartmentsService } from './service/departments.service';
import { DepartmentsController } from './controller/departments.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Department, DepartmentSchema } from './entities/department.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { Collections } from '@app/shared';

@Module({
  imports: [
    forwardRef(() => EmployeesModule),
    MongooseModule.forFeature([{ name: Collections.departments, schema: DepartmentSchema }])
  ],
  controllers: [DepartmentsController],
  exports: [DepartmentsService],
  providers: [DepartmentsService],
})
export class DepartmentsModule { }
