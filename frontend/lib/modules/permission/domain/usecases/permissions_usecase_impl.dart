import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/modules/permission/domain/repositories/permissions_repository.dart';
import 'package:taxzilla_app/modules/permission/domain/usecases/permissions_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class PermissionsUsecaseImpl implements PermissionsUsecase {
  final PermissionsRepository _permissionsRepository;

  PermissionsUsecaseImpl(this._permissionsRepository);

  @override
  Future<DataResponse<Permissions>> getPermissions(String id) async {
    return await _permissionsRepository.getPermissions(id);
  }

  @override
  Future<DataResponse<Permissions>> updatePermissions(
      String id, String permission, bool isEnabled) async {
    UpdatePermissionRequest request =
        UpdatePermissionRequest(isEnabled: isEnabled, permission: permission);

    return await _permissionsRepository.updatePermissions(id, request);
  }
}
