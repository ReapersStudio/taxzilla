import { Module } from '@nestjs/common';
import { PasswordSitesController } from './controller/password-sites.controller';
import { PasswordSitesService } from './service/password-sites.service';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { PasswordSiteSchema } from 'src/passwords/entities/password-site.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { S3Module } from '@app/s3';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.passwordSites, schema: PasswordSiteSchema },
    ]),
    EmployeesModule,
    S3Module,
  ],
  controllers: [PasswordSitesController],
  providers: [PasswordSitesService],
})
export class PasswordsModule {}
