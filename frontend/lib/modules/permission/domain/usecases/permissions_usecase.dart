import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class PermissionsUsecase {
  Future<DataResponse<Permissions>> getPermissions(String id);

  Future<DataResponse<Permissions>> updatePermissions(
      String id, String permission, bool isEnabled);
}
