import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_industry_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/industries/get_industries_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/industries/industries_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'industries_api_service.g.dart';

@RestApi()
abstract class IndustriesApiService {
  factory IndustriesApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _IndustriesApiService;

  @GET(ApiRoutes.industries)
  Future<HttpResponse<GetIndustriesResponse>> getIndustries({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.industriesWithId)
  Future<HttpResponse<IndustryResponse>> getIndustryById(@Path() String id);

  @DELETE(ApiRoutes.deactivateIndustry)
  Future<HttpResponse<IndustryResponse>> deactivateIndustry(@Path() String id);

  @PUT(ApiRoutes.activateIndustry)
  Future<HttpResponse<IndustryResponse>> activateIndustry(@Path() String id);

  @PUT(ApiRoutes.industriesWithId)
  Future<HttpResponse<IndustryResponse>> updateIndustry(
    @Path() String id,
    @Body() UpsertIndustryRequest industryUpdateDetails,
  );

  @POST(ApiRoutes.industries)
  Future<HttpResponse<IndustryResponse>> createIndustry(
      @Body() UpsertIndustryRequest industryUpdateDetails);
}
