import { forwardRef, Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections, WSAuthnGuard } from '@app/shared';
import { EmployeesModule } from 'src/employees/employees.module';
import { AccountsModule } from 'src/accounts/accounts.module';
import { ServicesModule } from 'src/services/services.module';
import { ConfigsModule } from 'src/configs/configs.module';
import { EnquiriesModule } from 'src/enquiries/enquiries.module';
import { JobSchema } from './entities/schema/job.schema';
import { JobsService } from './service/jobs.service';
import { JobsGateway } from './gateway/jobs.gateway';
import { JobsController } from './controller/jobs.controller';
import { JobsAnalyticsService } from './service/jobs-analytics.service';
import { JobsAnalyticsController } from './controller/jobs-analytics.controller';
import { JobsRepository } from './repository/jobs.repository';
import { ConnectionService } from 'src/tasks/service/connection.service';
import { ConnectionSchema } from '@app/shared/model/schema/connection.schema';
import { APP_GUARD } from '@nestjs/core';
import { UserModule } from 'src/users/user.module';
import { CompliantJobsService } from './service/compliant-jobs.service';
import { CompliantJobSchema } from './entities/schema/compliant-job.schema';


@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.connections, schema: ConnectionSchema },
      { name: Collections.jobs, schema: JobSchema },
      { name: Collections.compliantJobs, schema: CompliantJobSchema },
    ]),
    AccountsModule,
    ConfigsModule,
    EmployeesModule,
    ServicesModule,
    UserModule,
    forwardRef(() => EnquiriesModule),
  ],
  controllers: [JobsController, JobsAnalyticsController],
  exports: [JobsService, JobsAnalyticsService],
  providers: [JobsService, JobsAnalyticsService, CompliantJobsService, ConnectionService, JobsGateway, JobsRepository,
    {
      provide: APP_GUARD,
      useClass: WSAuthnGuard,
    },],
})
export class JobsModule { }