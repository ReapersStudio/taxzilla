import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_department_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DepartmentsRepository {
  Future<DataResponse<List<Department>>> getDepartments({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Department>> getDepartmentDetailsById(String id);

  Future<DataResponse<Department>> deactivateDepartment(String id);

  Future<DataResponse<Department>> activateDepartment(String id);

  Future<DataResponse<Department>> createDepartment(
      UpsertDepartmentRequest request);

  Future<DataResponse<Department>> updateDepartment(
      {required String id, required UpsertDepartmentRequest request});
}
