import { Module } from '@nestjs/common';
import { DocumentsService } from './service/documents.service';
import { DocumentsController } from './controller/documents.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { DocumentSchema } from './entities/document.schema';
import { JobsModule } from 'src/jobs/jobs.module';
import { EmployeesModule } from 'src/employees/employees.module';
import { S3Module } from '@app/s3';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.documents, schema: DocumentSchema }
    ]),
    EmployeesModule,
    JobsModule,
    S3Module,
  ],
  controllers: [DocumentsController],
  providers: [DocumentsService],
  exports: [DocumentsService],
})
export class DocumentsModule { }
