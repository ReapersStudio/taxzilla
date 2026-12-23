import { Module } from '@nestjs/common';
import { EnquiriesService } from './service/enquiries.service';
import { EnquiriesController } from './controller/enquiries.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { EnquirySchema } from 'src/enquiries/entities/enquiry.schema';
import { Collections } from '@app/shared';
import { AccountSchema } from 'src/accounts/entities/account.schema';
import { EmployeeSchema } from 'src/employees/entities/employee.schema';
import { ServiceSchema } from 'src/services/entities/service.schema';
import { UserModule } from 'src/users/user.module';
import { EmployeesModule } from 'src/employees/employees.module';
import { ConfigsModule } from 'src/configs/configs.module';
import { ServicesModule } from 'src/services/services.module';
import { EnquiryAnalyticsService } from './service/enquiry-analytics.service';
import { AccountsModule } from 'src/accounts/accounts.module';

@Module({
  imports: [
    AccountsModule,
    ConfigsModule,
    EmployeesModule,
    ServicesModule,
    UserModule,
    MongooseModule.forFeature([
      { name: Collections.enquiries, schema: EnquirySchema },
      { name: Collections.accounts, schema: AccountSchema },
      { name: Collections.employees, schema: EmployeeSchema },
      { name: Collections.services, schema: ServiceSchema },
    ])
  ],
  controllers: [EnquiriesController],
  exports: [EnquiriesService],
  providers: [EnquiriesService, EnquiryAnalyticsService],
})
export class EnquiriesModule { }
