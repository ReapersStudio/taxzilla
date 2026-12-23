import { Injectable } from '@nestjs/common';
import { CreateCountryDto } from '../dto/country/create-country.dto';
import { UpdateCountryDto } from '../dto/country/update-country.dto';
import { Model, Types } from 'mongoose';
import { InjectModel } from '@nestjs/mongoose';
import { Collections } from '@app/shared';
import { GetCountriesDto } from '../dto/country/get-countries.dto';
import { Country } from '../entities/country.schema';

@Injectable()
export class CountriesService {
  constructor(@InjectModel(Collections.optionsCountries) private countryModel: Model<Country>) { }

  async create(createCountryDto: CreateCountryDto): Promise<Country> {
    const createdCountry = new this.countryModel(createCountryDto);
    return createdCountry.save();
  }

  async findAll(getCountriesDto: GetCountriesDto): Promise<Country[]> {
    let sort: any = {};
    sort[getCountriesDto.sortBy] = getCountriesDto.sortOrder;

    let query = {};
    if (getCountriesDto.isActive != undefined) query = { isActive: getCountriesDto.isActive };
    return this.countryModel.find(query).collation({ locale: "en" }).sort(sort).exec();
  }

  async findOne(id: Types.ObjectId, isActive: boolean): Promise<Country | null> {
    let query: any = {};
    query._id = id;

    if (isActive !== undefined) {
      query.isActive = isActive;
    }
    return this.countryModel.findOne(query).exec();
  }

  async update(id: Types.ObjectId, updateCountryDto: UpdateCountryDto): Promise<Country | null> {
    return this.countryModel.findOneAndUpdate({ _id: id }, updateCountryDto, { new: true }).exec();
  }

  async updateActivate(id: Types.ObjectId, isActive: boolean = true): Promise<Country | null> {
    const updatedCountry = await this.countryModel.findOne({ _id: id }).exec();

    if (!updatedCountry || updatedCountry.isActive == isActive) {
      return null;
    }
    updatedCountry.isActive = isActive;
    await updatedCountry.save();
    return updatedCountry;
  }
}
