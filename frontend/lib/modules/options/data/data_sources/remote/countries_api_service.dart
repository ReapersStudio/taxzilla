import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_country_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/countries/countries_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/countries/get_countries_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'countries_api_service.g.dart';

@RestApi()
abstract class CountriesApiService {
  factory CountriesApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _CountriesApiService;

  @GET(ApiRoutes.countries)
  Future<HttpResponse<GetCountriesResponse>> getCountries({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.countriesWithId)
  Future<HttpResponse<CountryResponse>> getCountryById(@Path() String id);

  @DELETE(ApiRoutes.deactivateCountry)
  Future<HttpResponse<CountryResponse>> deactivateCountry(@Path() String id);

  @PUT(ApiRoutes.activateCountry)
  Future<HttpResponse<CountryResponse>> activateCountry(@Path() String id);

  @PUT(ApiRoutes.countriesWithId)
  Future<HttpResponse<CountryResponse>> updateCountry(
    @Path() String id,
    @Body() UpsertCountryRequest countryUpdateDetails,
  );

  @POST(ApiRoutes.countries)
  Future<HttpResponse<CountryResponse>> createCountry(
      @Body() UpsertCountryRequest countryUpdateDetails);
}
