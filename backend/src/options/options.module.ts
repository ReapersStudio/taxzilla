import { Module } from '@nestjs/common';
import { MongooseModule } from '@nestjs/mongoose';
import { CountriesController } from './controller/countries.controller';
import { CountriesService } from './service/countries.service';
import { DistrictsController } from './controller/districts.controller';
import { DistrictsService } from './service/districts.service';
import { DocsTypeController } from './controller/docs-type.controller';
import { DocsTypeService } from './service/docs-type.service';
import { IndustriesController } from './controller/industries.controller';
import { IndustriesService } from './service/industries.service';
import { StatesController } from './controller/states.controller';
import { StatesService } from './service/states.service';
import { SubIndustriesController } from './controller/sub-industries.controller';
import { SubIndustriesService } from './service/sub-industries.service';
import { VerticalsService } from './service/verticals.service';
import { VerticalsController } from './controller/verticals.controller';
import { Collections } from '@app/shared';
import { EmployeesModule } from 'src/employees/employees.module';
import { IndustrySchema } from './entities/industry.schema';
import { SubIndustrySchema } from './entities/sub-industry.schema';
import { VerticalSchema } from './entities/vertical.schema';
import { DocTypeSchema } from 'src/options/entities/doc-type.schema';
import { StateSchema } from './entities/state.schema';
import { DistrictSchema } from './entities/district.schema';
import { CountrySchema } from './entities/country.schema';

@Module({
  imports: [
    MongooseModule.forFeature([
      { name: Collections.optionsCountries, schema: CountrySchema },
      { name: Collections.optionsDistricts, schema: DistrictSchema },
      { name: Collections.optionsDocTypes, schema: DocTypeSchema },
      { name: Collections.optionsIndustries, schema: IndustrySchema },
      { name: Collections.optionsStates, schema: StateSchema },
      { name: Collections.optionsSubIndustries, schema: SubIndustrySchema },
      { name: Collections.optionsVerticals, schema: VerticalSchema },
    ]),
    EmployeesModule
  ],
  controllers: [CountriesController, DistrictsController, DocsTypeController, IndustriesController, StatesController, SubIndustriesController, VerticalsController],
  providers: [CountriesService, DistrictsService, DocsTypeService, IndustriesService, StatesService, SubIndustriesService, VerticalsService]
})
export class OptionsModule { }