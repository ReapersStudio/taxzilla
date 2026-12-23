import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_permission_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DesignationsRespository {
  Future<DataResponse<List<Designation>>> getDesignations({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Designation>> getDesignationDetailsById(String id);

  Future<DataResponse<Designation>> deactivateDesignation(String id);

  Future<DataResponse<Designation>> activateDesignation(String id);

  Future<DataResponse> applyDesignationPermissions(
      ApplyDesignationPermissionRequest id);

  Future<DataResponse<Designation>> createDesignation(
    UpsertDesignationRequest request,
  );

  Future<DataResponse<Designation>> updateDesignation({
    required String id,
    required UpsertDesignationRequest request,
  });

  Future<DataResponse<Designation>> updateDesignationPermission(
      {required String id, required UpdatePermissionRequest request});
}
