import { Module } from '@nestjs/common';
import { VendorsService } from './service/vendors.service';
import { VendorsController } from './controller/vendors.controller';
import { MongooseModule } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { VendorSchema } from 'src/vendors/entities/vendor.schema';
import { EmployeesModule } from 'src/employees/employees.module';
import { UserModule } from 'src/users/user.module';
import { VendorTypesController } from './controller/vendor-types.controller';
import { VendorTypesService } from './service/vendor-types.service';
import { VendorTypeSchema } from './entities/vendor-type.schema';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.vendors, schema: VendorSchema },
      { name: Collections.optionsVendorTypes, schema: VendorTypeSchema },
    ]),
    EmployeesModule,
    UserModule,
  ],
  controllers: [VendorsController, VendorTypesController],
  providers: [VendorsService, VendorTypesService],
})
export class VendorsModule {}
