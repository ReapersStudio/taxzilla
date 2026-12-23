import { Module, forwardRef } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import {
  Collections,
  MigrateCROEventSchema,
} from '@app/shared';
import { DepartmentsModule } from 'src/departments/departments.module';
import { DesignationsModule } from 'src/designations/designations.module';
import { UserModule } from 'src/users/user.module';
import { EmployeePermissionService } from './service/employee-permission.service';
import { EmployeesService } from './service/employees.service';
import { EmployeesController } from './controller/employees.controller';
import { EmployeeSchema } from './entities/employee.schema';
import { EmployeeUserPermissionSchema } from './entities/employee-user-permission.schema';
import { UserSchema } from 'src/users/entities/user.schema';
import { DesignationSchema } from 'src/designations/entities/designation.schema';
import { DepartmentSchema } from 'src/departments/entities/department.schema';
import { BranchSchema } from 'src/branches/entities/branch.schema';
import { ConfigsModule } from 'src/configs/configs.module';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.branches, schema: BranchSchema },
      { name: Collections.departments, schema: DepartmentSchema },
      { name: Collections.designations, schema: DesignationSchema },
      { name: Collections.employees, schema: EmployeeSchema },
      { name: Collections.employeesPermision, schema: EmployeeUserPermissionSchema },
      { name: Collections.eventsMigrateCRO, schema: MigrateCROEventSchema },
      { name: Collections.users, schema: UserSchema },
    ]),
    forwardRef(() => DepartmentsModule),
    forwardRef(() => DesignationsModule),
    forwardRef(() => UserModule),
    forwardRef(() => ConfigsModule),
  ],
  controllers: [EmployeesController],
  exports: [EmployeesService, EmployeePermissionService],
  providers: [EmployeesService, EmployeePermissionService],
})
export class EmployeesModule { }