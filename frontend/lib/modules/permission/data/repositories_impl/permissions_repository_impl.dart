import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/permission/data/data_source/permissions_api_service.dart';
import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/modules/permission/data/model/response/get_permissions_response.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/modules/permission/domain/repositories/permissions_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class PermissionsRepositoryImpl implements PermissionsRepository {
  final PermissionsApiService _permissionsApiService;

  PermissionsRepositoryImpl(this._permissionsApiService);

  @override
  Future<DataResponse<Permissions>> getPermissions(String id) async {
    try {
      final HttpResponse<GetPermissionsResponse> response =
          await _permissionsApiService.getPermissions(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Permissions>> updatePermissions(
      String employeeId, UpdatePermissionRequest request) async {
    try {
      final HttpResponse<GetPermissionsResponse> response =
          await _permissionsApiService.updatePermissions(employeeId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
