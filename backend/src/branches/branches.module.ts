import { Module } from '@nestjs/common';
import { BranchesService } from './service/branches.service';
import { BranchesController } from './controller/branches.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Branch, BranchSchema } from './entities/branch.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { Collections } from '@app/shared';

@Module({
  imports: [
    MongooseModule.forFeature([{ name: Collections.branches, schema: BranchSchema }]),
    EmployeesModule
  ],
  controllers: [BranchesController],
  providers: [BranchesService],
})
export class BranchesModule { }
