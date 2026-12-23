import 'package:taxzilla_app/modules/options/data/model/request/upsert_country_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class CountriesRepository {
  Future<DataResponse<List<Country>>> getCountries({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Country>> getCountryDetailsById(String id);

  Future<DataResponse<Country>> activateCountry(String id);

  Future<DataResponse<Country>> deactivateCountry(String id);

  Future<DataResponse<Country>> createCountry(
    UpsertCountryRequest request,
  );

  Future<DataResponse<Country>> updateCountry({
    required String id,
    required UpsertCountryRequest request,
  });
}
