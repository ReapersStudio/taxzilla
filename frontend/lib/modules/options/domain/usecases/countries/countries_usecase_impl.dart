import 'package:taxzilla_app/modules/options/data/model/request/upsert_country_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/countries_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/countries/countries_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class CountriesUseCaseImpl implements CountriesUseCase {
  final CountriesRepository _countriesRepository;

  CountriesUseCaseImpl(this._countriesRepository);
  @override
  Future<DataResponse<List<Country>>> getCountries({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _countriesRepository.getCountries(
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
    );
  }

  @override
  Future<DataResponse<Country>> createCountry({
    required String name,
    required String shortName,
    required int code,
  }) async {
    UpsertCountryRequest request =
        UpsertCountryRequest(name: name, shortName: shortName, code: code);

    return await _countriesRepository.createCountry(request);
  }

  @override
  Future<DataResponse<Country>> deactivateCountry(String id) async {
    return await _countriesRepository.deactivateCountry(id);
  }

  @override
  Future<DataResponse<Country>> activateCountry(String id) async {
    return await _countriesRepository.activateCountry(id);
  }

  @override
  Future<DataResponse<Country>> getCountryDetailsById(String id) async {
    return await _countriesRepository.getCountryDetailsById(id);
  }

  @override
  Future<DataResponse<Country>> updateCountry({
    required String id,
    required String name,
    required String shortName,
    required int code,
  }) async {
    UpsertCountryRequest request =
        UpsertCountryRequest(name: name, shortName: shortName, code: code);

    return await _countriesRepository.updateCountry(id: id, request: request);
  }
}
