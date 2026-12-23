import { Module } from '@nestjs/common';
import { UtilsService } from './service/utils.service';
import { UtilsController } from './controller/utils.controller';

@Module({
  controllers: [UtilsController],
  providers: [UtilsService],
})
export class UtilsModule { }
