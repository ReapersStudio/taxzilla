import { AgentsSchema } from "./entities/agent.schema";
import { Module } from "@nestjs/common";
import { MongooseModule } from "@nestjs/mongoose";
import { AgentsService } from "./service/agents.service";
import { AgentsController } from "./controller/agents.controller";
import { Collections } from "@app/shared";
import { UserModule } from "src/users/user.module";
import { EmployeesModule } from "src/employees/employees.module";


@Module({
  imports: [
    UserModule,
    EmployeesModule,
    MongooseModule.forFeature([
      { name: Collections.agents, schema: AgentsSchema },
      
    ])
  ],
  controllers: [AgentsController],
  exports: [AgentsService],
  providers: [AgentsService],
})
export class AgentsModule { }