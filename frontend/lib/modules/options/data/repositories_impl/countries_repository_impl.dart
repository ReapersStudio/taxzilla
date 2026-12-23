import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/countries_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_country_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/countries_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class CountriesRepositoryImpl implements CountriesRepository {
  final CountriesApiService _countriesApiService;
  CountriesRepositoryImpl(this._countriesApiService);

  @override
  Future<DataResponse<List<Country>>> getCountries({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final response = await _countriesApiService.getCountries(
        isActive: isActive,
        sortOrder: sortOrder,
        sortBy: sortBy,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<Country>> createCountry(
      UpsertCountryRequest request) async {
    try {
      final response = await _countriesApiService.createCountry(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<Country>> activateCountry(String id) async {
    try {
      final response = await _countriesApiService.activateCountry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Country>> deactivateCountry(String id) async {
    try {
      final response = await _countriesApiService.deactivateCountry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Country>> getCountryDetailsById(String id) async {
    try {
      final response = await _countriesApiService.getCountryById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<Country>> updateCountry(
      {required String id, required UpsertCountryRequest request}) async {
    try {
      final response = await _countriesApiService.updateCountry(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }
}
