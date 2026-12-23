import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_permission_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/designations_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/designations/designations_usecase.dart';
import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DesignationsUsecaseImpl implements DesignationsUsecase {
  final DesignationsRespository _designationsRespository;

  DesignationsUsecaseImpl(this._designationsRespository);

  @override
  Future<DataResponse<Designation>> createDesignation(
      {required String name}) async {
    UpsertDesignationRequest request = UpsertDesignationRequest(name: name);

    return await _designationsRespository.createDesignation(request);
  }

  @override
  Future<DataResponse<Designation>> deactivateDesignation(String id) async {
    return await _designationsRespository.deactivateDesignation(id);
  }

  @override
  Future<DataResponse<Designation>> activateDesignation(String id) async {
    return await _designationsRespository.activateDesignation(id);
  }

  @override
  Future<DataResponse> applyDesignationPermissions(String id) async {
    ApplyDesignationPermissionRequest request =
        ApplyDesignationPermissionRequest(designation: id);
    return await _designationsRespository.applyDesignationPermissions(request);
  }

  @override
  Future<DataResponse<Designation>> getDesignationDetailsById(String id) async {
    return await _designationsRespository.getDesignationDetailsById(id);
  }

  @override
  Future<DataResponse<List<Designation>>> getDesignations({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _designationsRespository.getDesignations(
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
    );
  }

  @override
  Future<DataResponse<Designation>> updateDesignation(
      {required String id, required String name}) async {
    UpsertDesignationRequest request = UpsertDesignationRequest(name: name);

    return await _designationsRespository.updateDesignation(
        id: id, request: request);
  }

  @override
  Future<DataResponse<Designation>> updateDesignationPermission({
    required String id,
    required bool isEnabled,
    required String permission,
  }) async {
    UpdatePermissionRequest request =
        UpdatePermissionRequest(isEnabled: isEnabled, permission: permission);

    return await _designationsRespository.updateDesignationPermission(
        id: id, request: request);
  }
}
