import { Module } from '@nestjs/common';
import { RequiredDocsService } from './service/required-docs.service';
import { RequiredDocsController } from './controller/required-docs.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { RequiredDocumentSchema } from 'src/required_docs/entities/required-document.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { ServicesModule } from 'src/services/services.module';

@Module({
  imports: [
    MongooseModule.forFeature([{ name: Collections.serviceRequiredDocuments, schema: RequiredDocumentSchema }]),
    EmployeesModule,
    ServicesModule,
  ],
  controllers: [RequiredDocsController],
  providers: [RequiredDocsService],
})
export class RequiredDocsModule { }
