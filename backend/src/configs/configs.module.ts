import { forwardRef, Module } from '@nestjs/common';
import { ConfigsService } from './service/configs.service';
import { ConfigsController } from './controller/configs.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { ConfigSchema } from 'src/configs/entities/config.schema';
import { Collections } from '@app/shared';
import { EmployeesModule } from 'src/employees/employees.module';
import { S3Module } from '@app/s3';

@Module({
  imports: [
    MongooseModule.forFeature([{ name: Collections.configs, schema: ConfigSchema }]),
    forwardRef(() => EmployeesModule),
    S3Module,
  ],
  exports: [ConfigsService],
  controllers: [ConfigsController],
  providers: [ConfigsService],
})
export class ConfigsModule { }
