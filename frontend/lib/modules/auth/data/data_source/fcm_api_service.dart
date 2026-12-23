import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/auth/data/model/request/add_fcm_token_request.dart';
import 'package:taxzilla_app/modules/auth/data/model/request/remove_fcm_token_request.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'fcm_api_service.g.dart';

@RestApi()
abstract class FCMApiService {
  factory FCMApiService(Dio dio,
      {String? baseUrl, ParseErrorLogger? errorLogger}) = _FCMApiService;

  @POST(ApiRoutes.fcmToken)
  Future<HttpResponse<MessageResponse>> addFcmToken(
    @Path() String id,
    @Body() AddFcmTokenRequest request,
  );

  @DELETE(ApiRoutes.fcmToken)
  Future<HttpResponse<MessageResponse>> removeFcmToken(
    @Path() String id,
    @Body() RemoveFcmTokenRequest request,
  );
}
