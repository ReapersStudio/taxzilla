import { forwardRef, Module } from "@nestjs/common";
import { MongooseModule } from "@nestjs/mongoose";
import { AuthnGuard, Collections } from "@app/shared";
import { AccountSchema } from "./entities/account.schema";
import { AccountsController } from "./controller/accounts.controller";
import { AccountsService } from "./service/accounts.service";
import { AccountAccessSchema } from "./entities/account-access.schema";
import { ClientsModule } from "src/clients/clients.module";
import { AgentsModule } from "src/agents/agents.module";
import { EmployeesModule } from "src/employees/employees.module";
import { S3Module } from "@app/s3";


@Module({
  imports: [
    forwardRef(() => AgentsModule),
    EmployeesModule,
    S3Module,
    forwardRef(() => ClientsModule),
    MongooseModule.forFeature([
      { name: Collections.accounts, schema: AccountSchema },
      { name: Collections.accountAccess, schema: AccountAccessSchema },
    ])
  ],
  controllers: [AccountsController],
  exports: [AccountsService],
  providers: [AccountsService, AuthnGuard],
})
export class AccountsModule { }