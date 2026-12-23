import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/employee.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class EmployeesUsecase {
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

  Future<DataResponse> createEmployee({
    required String firstName,
    String? middleName,
    String? lastName,
    required String workEmail,
    required String password,
    required int countryCode,
    required int mobileNumber,
    required bool isPrimary,
    required bool isWhatsApp,
    required String branch,
    required String department,
    required String designation,
    DateTime? joinedOn,
    required String employeeId,
    required String gender,
  });

  Future<DataResponse> deactivateEmployee(
      {required String id, required String migrateTo});

  Future<DataResponse> activateEmployee(String id);

  Future<DataResponse<Permissions>> applyDesignation(
      String id, String designationId);

  Future<DataResponse> updateEmployee({
    required String id,
    required String branch,
    required String department,
    required String designation,
    DateTime? joinedOn,
    required String employeeId,
  });
}
