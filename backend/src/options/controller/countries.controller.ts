import { Controller, Get, Post, Body, Param, Delete, Query, Put, UseGuards, HttpException, HttpStatus, Logger } from '@nestjs/common';
import { CountriesService } from '../service/countries.service';
import { CreateCountryDto } from '../dto/country/create-country.dto';
import { UpdateCountryDto } from '../dto/country/update-country.dto';
import { AuthzGuard, AuthnGuard, ParseObjectIdPipe, Policies, Policy, Routes } from '@app/shared';
import { Types } from 'mongoose';
import { GetCountriesDto } from '../dto/country/get-countries.dto';

@Controller(Routes.optionsCountries)
export class CountriesController {

  constructor(private readonly countriesService: CountriesService) { }


  @Post()
  @Policy(Policies.optionsCountryCreateCountry)
  @UseGuards(AuthnGuard, AuthzGuard)
  async create(@Body() createCountryDto: CreateCountryDto) {
    try {
      const createdCountry = await this.countriesService.create(createCountryDto);
      return {
        message: 'Country created successfully',
        data: createdCountry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error creating country', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get()
  async findAll(@Query() getCountriesDto: GetCountriesDto) {
    try {
      const countries = await this.countriesService.findAll(getCountriesDto);
      return {
        message: 'Countries fetched successfully',
        data: countries
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching countries', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Get(':id')
  @Policy(Policies.optionsCountryViewCountries)
  @UseGuards(AuthnGuard, AuthzGuard)
  async findOne(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Query('isActive') isActive: boolean) {
    try {
      const country = await this.countriesService.findOne(id, isActive);
      return {
        message: 'Country fetched successfully',
        data: country
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error fetching country', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Put(':id')
  @Policy(Policies.optionsCountryEditCountry)
  @UseGuards(AuthnGuard, AuthzGuard)
  async update(@Param('id', ParseObjectIdPipe) id: Types.ObjectId, @Body() updateCountryDto: UpdateCountryDto) {
    try {
      const country = await this.countriesService.update(id, updateCountryDto);
      return {
        message: 'Country updated successfully',
        data: country
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error updating country', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }

  @Put(':id/activate')
  @Policy(Policies.optionsCountryActivateCountry)
  @UseGuards(AuthnGuard, AuthzGuard)
  async activate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const activatedCountry = await this.countriesService.updateActivate(id, true);

      if (activatedCountry == null) {
        throw new HttpException('Can\'t find country or already activated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Country activated successfully',
        data: activatedCountry
      }
    } catch (error) {
      Logger.error(error)

      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error activating country', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }


  @Delete(':id/deactivate')
  @Policy(Policies.optionsCountryDeactivateCountry)
  @UseGuards(AuthnGuard, AuthzGuard)
  async deactivate(@Param('id', ParseObjectIdPipe) id: Types.ObjectId) {
    try {
      const deactivatedCountry = await this.countriesService.updateActivate(id, false);

      if (deactivatedCountry == null) {
        throw new HttpException('Can\'t find country or already deactivated.', HttpStatus.BAD_REQUEST)
      }

      return {
        message: 'Country deactivated successfully',
        data: deactivatedCountry
      }
    } catch (error) {
      Logger.error(error)
      if (error instanceof HttpException) throw error;
      throw new HttpException(error.message ?? 'Error deactivating country', HttpStatus.INTERNAL_SERVER_ERROR)
    }
  }
}
