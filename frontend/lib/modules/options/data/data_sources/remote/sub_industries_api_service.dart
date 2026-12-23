import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_sub_industry_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/sub_industries/get_sub_industries_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/sub_industries/sub_industry_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/sub_industries/upsert_sub_industry_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'sub_industries_api_service.g.dart';

@RestApi()
abstract class SubIndustriesApiService {
  factory SubIndustriesApiService(Dio dio,
      {String baseUrl,
      ParseErrorLogger? errorLogger}) = _SubIndustriesApiService;

  @GET(ApiRoutes.subIndustries)
  Future<HttpResponse<GetSubIndustriesResponse>> getSubIndustries({
    @Query(ApiArguments.industry) String? industries,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.subIndustriesWithId)
  Future<HttpResponse<SubIndustryResponse>> getSubIndustryById(
      @Path() String id);

  @DELETE(ApiRoutes.deactivateSubIndustry)
  Future<HttpResponse<UpsertSubIndustryResponse>> deactivateSubIndustry(
      @Path() String id);

  @PUT(ApiRoutes.activateSubIndustry)
  Future<HttpResponse<UpsertSubIndustryResponse>> activateSubIndustry(
      @Path() String id);

  @PUT(ApiRoutes.subIndustriesWithId)
  Future<HttpResponse<UpsertSubIndustryResponse>> updateSubIndustry(
    @Path() String id,
    @Body() UpsertSubIndustryRequest subIndustryUpdateDetails,
  );

  @POST(ApiRoutes.subIndustries)
  Future<HttpResponse<UpsertSubIndustryResponse>> createSubIndustry(
      @Body() UpsertSubIndustryRequest subIndustryDetails);
}
