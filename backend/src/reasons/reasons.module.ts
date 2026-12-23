import { Module } from '@nestjs/common';
import { ReasonsService } from './services/reasons.service';
import { ReasonsController } from './controller/reasons.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { EmployeesModule } from 'src/employees/employees.module';
import { ReasonSchema } from './entities/reason.schema';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.optionsReasons, schema: ReasonSchema },
    ]),
    EmployeesModule
  ],
  controllers: [ReasonsController],
  providers: [ReasonsService],
})
export class ReasonsModule { }
