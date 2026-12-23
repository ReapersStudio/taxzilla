import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/options/data/model/request/reason/upsert_reason_request.dart';
import 'package:taxzilla_app/modules/options/data/model/response/reason/get_reasons_response.dart';
import 'package:taxzilla_app/modules/options/data/model/response/reason/reason_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'reasons_api_service.g.dart';

@RestApi()
abstract class ReasonsApiService {
  factory ReasonsApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _ReasonsApiService;

  @GET(ApiRoutes.reasons)
  Future<HttpResponse<GetReasonsResponse>> getReasons({
    @Query(ApiArguments.type) String? type,
  });

  @GET(ApiRoutes.reasonsWithId)
  Future<HttpResponse<ReasonResponse>> getReasonById(@Path() String id);

  @DELETE(ApiRoutes.deactivateReason)
  Future<HttpResponse<ReasonResponse>> deactivateReason(@Path() String id);

  @PATCH(ApiRoutes.reasonsWithId)
  Future<HttpResponse<ReasonResponse>> updateReason(
    @Path() String id,
    @Body() UpsertReasonRequest request,
  );

  @POST(ApiRoutes.reasons)
  Future<HttpResponse<ReasonResponse>> createReason(
    @Body() UpsertReasonRequest request,
  );
}
