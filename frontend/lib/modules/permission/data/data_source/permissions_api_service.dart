import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/modules/permission/data/model/response/get_permissions_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'permissions_api_service.g.dart';

@RestApi()
abstract class PermissionsApiService {
  factory PermissionsApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _PermissionsApiService;

  @GET(ApiRoutes.permissions)
  Future<HttpResponse<GetPermissionsResponse>> getPermissions(
    @Path() String id,
  );

  @POST(ApiRoutes.permissions)
  Future<HttpResponse<GetPermissionsResponse>> updatePermissions(
    @Path() String id,
    @Body() UpdatePermissionRequest request,
  );
}
