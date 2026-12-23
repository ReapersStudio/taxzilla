import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/employee/deactivate_employee_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_employee_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/contact_number.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/employee.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/employees_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/employees/employees_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class EmployeesUsecaseImpl implements EmployeesUsecase {
  final EmployeesRespository _employeesRespository;

  EmployeesUsecaseImpl(this._employeesRespository);

  @override
  Future<DataResponse<Permissions>> applyDesignation(
      String id, String designationId) async {
    ApplyDesignationRequest request =
        ApplyDesignationRequest(designationId: designationId);
    return await _employeesRespository.applyDesignation(id, request);
  }

  @override
  Future<DataResponse> activateEmployee(String id) async {
    return await _employeesRespository.activateEmployee(id);
  }

  @override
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
  }) async {
    Name name = Name(
      first: firstName,
      middle: middleName,
      last: lastName,
    );
    ContactNumber contactNumber = ContactNumber(
      countryCode: countryCode,
      number: mobileNumber,
      isPrimary: isPrimary,
      isWhatsApp: isWhatsApp,
    );

    UpsertEmployeeRequest request = UpsertEmployeeRequest(
      name: name,
      email: workEmail,
      password: password,
      contactNumber: contactNumber,
      branch: branch,
      department: department,
      designation: designation,
      joinedOn: joinedOn,
      employeeId: employeeId,
      gender: gender,
    );
    return await _employeesRespository.createEmployee(request);
  }

  @override
  Future<DataResponse> deactivateEmployee(
      {required String id, required String migrateTo}) async {
    DeactivateEmployeeRequest request =
        DeactivateEmployeeRequest(id: id, migrateTo: migrateTo);

    return await _employeesRespository.deactivateEmployee(request);
  }

  @override
  Future<DataResponse<Employee>> getEmployeeDetailsById(String id) async {
    return await _employeesRespository.getEmployeeDetailsById(id);
  }

  @override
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
  }) async {
    return await _employeesRespository.getEmployees(
      branches: branches,
      departments: departments,
      designations: designations,
      isActive: isActive,
      sortOrder: sortOrder,
      sortBy: sortBy,
      countries: countries,
      states: states,
      roles: roles,
      districts: districts,
      name: name,
      limit: limit,
      page: page,
    );
  }

  @override
  Future<DataResponse> updateEmployee({
    required String id,
    required String branch,
    required String department,
    required String designation,
    DateTime? joinedOn,
    required String employeeId,
  }) async {
    UpsertEmployeeRequest request = UpsertEmployeeRequest(
      branch: branch,
      department: department,
      designation: designation,
      joinedOn: joinedOn,
      employeeId: employeeId,
    );

    return await _employeesRespository.updateEmployee(id: id, request: request);
  }
}
