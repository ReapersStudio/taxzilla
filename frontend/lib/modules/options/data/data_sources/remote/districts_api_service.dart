import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_district_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/districts/district_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/districts/get_districts_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';
part 'districts_api_service.g.dart';

@RestApi()
abstract class DistrictsApiService {
  factory DistrictsApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _DistrictsApiService;

  @GET(ApiRoutes.districts)
  Future<HttpResponse<GetDistrictsResponse>> getDistricts({
    @Query(ApiArguments.state) String? states,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.districtWithId)
  Future<HttpResponse<DistrictResponse>> getDistrictById(@Path() String id);

  @DELETE(ApiRoutes.deactivateDistrict)
  Future<HttpResponse<DistrictResponse>> deactivateDistrict(@Path() String id);

  @PUT(ApiRoutes.activateDistrict)
  Future<HttpResponse<DistrictResponse>> activateDistrict(@Path() String id);

  @PUT(ApiRoutes.districtWithId)
  Future<HttpResponse<DistrictResponse>> updateDistrict(
    @Path() String id,
    @Body() UpsertDistrictRequest districtUpdateDetails,
  );

  @POST(ApiRoutes.districts)
  Future<HttpResponse<DistrictResponse>> createDistrict(
    @Body() UpsertDistrictRequest districtCreateDetails,
  );
}
