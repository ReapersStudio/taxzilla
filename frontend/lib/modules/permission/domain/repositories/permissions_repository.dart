import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class PermissionsRepository {
  Future<DataResponse<Permissions>> getPermissions(String id);

  Future<DataResponse<Permissions>> updatePermissions(
      String employeeId, UpdatePermissionRequest request);
}
