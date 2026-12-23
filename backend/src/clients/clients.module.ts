import { forwardRef, Module } from '@nestjs/common';
import { ClientsService } from './service/clients.service';
import { ClientsController } from './controller/clients.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { ClientSchema } from './entities/client.schema';
import { AccountSchema } from 'src/accounts/entities/account.schema';
import { AccountAccessSchema } from 'src/accounts/entities/account-access.schema';
import { UserModule } from 'src/users/user.module';
import { AccountsModule } from 'src/accounts/accounts.module';
import { Collections } from '@app/shared';
import { EmployeesModule } from 'src/employees/employees.module';
import { ClientAnalyticsService } from './service/client-analytics.service';

@Module({
  imports: [
    forwardRef(() => AccountsModule),
    EmployeesModule,
    UserModule,
    MongooseModule.forFeature([
      { name: Collections.accounts, schema: AccountSchema },
      { name: Collections.accountAccess, schema: AccountAccessSchema },
      { name: Collections.clients, schema: ClientSchema },
    ])
  ],
  exports: [ClientsService],
  controllers: [ClientsController],
  providers: [ClientsService, ClientAnalyticsService],
})
export class ClientsModule { }
