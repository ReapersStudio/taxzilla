import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class DepartmentsUsecase {
  Future<DataResponse<List<Department>>> getDepartments({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  });

  Future<DataResponse<Department>> getDepartmentDetailsById(String id);

  Future<DataResponse<Department>> deactivateDepartment(String id);

  Future<DataResponse<Department>> activateDepartment(String id);

  Future<DataResponse<Department>> createDepartment({
    required String name,
    required String description,
    required String code,
  });

  Future<DataResponse<Department>> updateDepartment({
    required String id,
    required String name,
    required String description,
    required String code,
  });
}
