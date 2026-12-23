import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/services/data/model/request/upsert_vertical_request.dart';
import 'package:taxzilla_app/modules/services/data/model/response/get_verticals_response.dart';
import 'package:taxzilla_app/modules/services/data/model/response/verticals_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'verticals_api_service.g.dart';

@RestApi()
abstract class VerticalsApiService {
  factory VerticalsApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _VerticalsApiService;

  @GET(ApiRoutes.verticals)
  Future<HttpResponse<GetVerticalsResponse>> getVerticals({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.verticalWithId)
  Future<HttpResponse<VerticalResponse>> getVerticalById(@Path() String id);

  @DELETE(ApiRoutes.deactivateVertical)
  Future<HttpResponse<VerticalResponse>> deactivateVertical(@Path() String id);

  @PUT(ApiRoutes.activateVertical)
  Future<HttpResponse<VerticalResponse>> activateVertical(@Path() String id);

  @PUT(ApiRoutes.verticalWithId)
  Future<HttpResponse<VerticalResponse>> updateVertical(
    @Path() String id,
    @Body() UpsertVerticalRequest verticalUpdateDetails,
  );

  @POST(ApiRoutes.verticals)
  Future<HttpResponse<VerticalResponse>> createVertical(
      @Body() UpsertVerticalRequest verticalDetails);
}
