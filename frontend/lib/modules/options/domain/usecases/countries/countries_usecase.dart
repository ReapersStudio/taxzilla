import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class CountriesUseCase {
  Future<DataResponse<List<Country>>> getCountries({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Country>> getCountryDetailsById(String id);

  Future<DataResponse<Country>> deactivateCountry(String id);

  Future<DataResponse<Country>> activateCountry(String id);

  Future<DataResponse<Country>> createCountry({
    required String name,
    required String shortName,
    required int code,
  });

  Future<DataResponse<Country>> updateCountry({
    required String id,
    required String name,
    required String shortName,
    required int code,
  });
}
