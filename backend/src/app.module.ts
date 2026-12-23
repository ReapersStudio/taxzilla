import { Module } from '@nestjs/common';
import { ConfigModule } from '@nestjs/config';
import { APP_FILTER, APP_INTERCEPTOR } from '@nestjs/core';
import { EventEmitterModule } from '@nestjs/event-emitter';
import { MongooseModule } from '@nestjs/mongoose';
import { ScheduleModule } from '@nestjs/schedule';
import { SentryGlobalFilter, SentryModule } from '@sentry/nestjs/setup';
import { AgentsModule } from './agents/agents.module';
import { AuthModule } from './auth/auth.module';
import { BranchesModule } from './branches/branches.module';
import { ClientsModule } from './clients/clients.module';
import { DepartmentsModule } from './departments/departments.module';
import { DesignationsModule } from './designations/designations.module';
import { EmployeesModule } from './employees/employees.module';
import { OptionsModule } from './options/options.module';
import { ServicesModule } from './services/services.module';
import { AccountsModule } from './accounts/accounts.module';
import { ConfigsModule } from './configs/configs.module';
import { EnquiriesModule } from './enquiries/enquiries.module';
import { UserModule } from './users/user.module';
import { DocumentsModule } from './documents/documents.module';
import { JobsModule } from './jobs/jobs.module';
import { TasksModule } from './tasks/tasks.module';
import { NotificationsModule } from './notifications/notifications.module';
import { ReasonsModule } from './reasons/reasons.module';
import { VendorsModule } from './vendors/vendors.module';
import { RequiredDocsModule } from './required_docs/required-docs.module';
import { PasswordsModule } from './passwords/passwords.module';
import { CacheModule } from '@nestjs/cache-manager';
import { BigIntInterceptor } from '@app/shared/interceptor/bigint-serialization';
import { UtilsModule } from './utils/utils.module';
import { HealthModule } from './health/health.module';


@Module({
  imports: [
    CacheModule.register({
      isGlobal: true,
      ttl: 0,
    }),
    ConfigModule.forRoot({ cache: true }),
    EventEmitterModule.forRoot(),
    MongooseModule.forRoot(process.env.MONGODB_CONNECTION_URI as string),
    ScheduleModule.forRoot(),
    SentryModule.forRoot(),
    AccountsModule,
    AgentsModule,
    AuthModule,
    BranchesModule,
    ClientsModule,
    ConfigsModule,
    DepartmentsModule,
    DesignationsModule,
    DocumentsModule,
    EmployeesModule,
    EnquiriesModule,
    HealthModule,
    JobsModule,
    NotificationsModule,
    OptionsModule,
    PasswordsModule,
    ReasonsModule,
    RequiredDocsModule,
    ServicesModule,
    TasksModule,
    UserModule,
    VendorsModule,
    UtilsModule,
  ],
  providers: [{
    provide: APP_FILTER,
    useClass: SentryGlobalFilter,
  },
  {
    provide: APP_INTERCEPTOR,
    useClass: BigIntInterceptor,
  },
  ],
})
export class AppModule { }