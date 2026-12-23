import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_department_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/departments_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/departments/departments_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DepartmentsUsecaseImpl implements DepartmentsUsecase {
  final DepartmentsRepository _departmentsRepository;

  DepartmentsUsecaseImpl(this._departmentsRepository);

  @override
  Future<DataResponse<Department>> createDepartment({
    required String name,
    required String description,
    required String code,
  }) async {
    UpsertDepartmentRequest request = UpsertDepartmentRequest(
        name: name, code: code, description: description);

    return await _departmentsRepository.createDepartment(request);
  }

  @override
  Future<DataResponse<Department>> deactivateDepartment(String id) async {
    return await _departmentsRepository.deactivateDepartment(id);
  }

  @override
  Future<DataResponse<Department>> activateDepartment(String id) async {
    return await _departmentsRepository.activateDepartment(id);
  }

  @override
  Future<DataResponse<Department>> getDepartmentDetailsById(String id) async {
    return await _departmentsRepository.getDepartmentDetailsById(id);
  }

  @override
  Future<DataResponse<List<Department>>> getDepartments({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    return await _departmentsRepository.getDepartments(
      isActive: isActive,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  @override
  Future<DataResponse<Department>> updateDepartment({
    required String id,
    required String name,
    required String description,
    required String code,
  }) async {
    UpsertDepartmentRequest request = UpsertDepartmentRequest(
        name: name, description: description, code: code);

    return await _departmentsRepository.updateDepartment(
        id: id, request: request);
  }
}
