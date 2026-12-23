import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DesignationsUsecase {
  Future<DataResponse<List<Designation>>> getDesignations({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Designation>> getDesignationDetailsById(
    String id,
  );

  Future<DataResponse<Designation>> deactivateDesignation(String id);

  Future<DataResponse<Designation>> activateDesignation(String id);

  Future<DataResponse> applyDesignationPermissions(String id);

  Future<DataResponse<Designation>> createDesignation({required String name});

  Future<DataResponse<Designation>> updateDesignation(
      {required String id, required String name});

  Future<DataResponse<Designation>> updateDesignationPermission({
    required String id,
    required bool isEnabled,
    required String permission,
  });
}
