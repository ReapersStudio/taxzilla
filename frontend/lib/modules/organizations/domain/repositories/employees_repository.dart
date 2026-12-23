import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/employee/deactivate_employee_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_employee_request.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/employee.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class EmployeesRespository {
  Future<DataResponse<UsersData>> getEmployees({
    List<String>? branches,
    List<String>? departments,
    List<String>? designations,
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    List<String>? roles,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  });

  Future<DataResponse<Employee>> getEmployeeDetailsById(String id);

  Future<DataResponse> createEmployee(UpsertEmployeeRequest request);

  Future<DataResponse> deactivateEmployee(DeactivateEmployeeRequest request);

  Future<DataResponse> activateEmployee(String id);

  Future<DataResponse<Permissions>> applyDesignation(
      String id, ApplyDesignationRequest request);

  Future<DataResponse> updateEmployee({
    required String id,
    required UpsertEmployeeRequest request,
  });
}
