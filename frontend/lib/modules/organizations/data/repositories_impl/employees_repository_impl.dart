import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/employee_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/employee/deactivate_employee_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_employee_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/employee.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/employees_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class EmployeesRespositoryImpl implements EmployeesRespository {
  final EmployeeApiService _employeeApiService;

  EmployeesRespositoryImpl(this._employeeApiService);

  @override
  Future<DataResponse<Permissions>> applyDesignation(
      String id, ApplyDesignationRequest request) async {
    try {
      final response = await _employeeApiService.applyDesignation(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> activateEmployee(String id) async {
    try {
      final response = await _employeeApiService.activateEmployee(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> createEmployee(UpsertEmployeeRequest request) async {
    try {
      final response = await _employeeApiService.createEmployee(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      safePrint('Tag: Create employee failed $e');
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> deactivateEmployee(
      DeactivateEmployeeRequest request) async {
    try {
      final response =
          await _employeeApiService.deactivateEmployee(request.id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse<Employee>> getEmployeeDetailsById(String id) async {
    try {
      final response = await _employeeApiService.getEmployeeById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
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
    try {
      final response = await _employeeApiService.getEmployees(
        branch: branches.isNullOrEmpty() ? null : branches?.join(','),
        department: departments.isNullOrEmpty() ? null : departments?.join(','),
        designation:
            designations.isNullOrEmpty() ? null : designations?.join(','),
        isActive: isActive,
        sortOrder: sortOrder,
        sortBy: sortBy,
        countries: countries.isNullOrEmpty() ? null : countries?.join(','),
        states: states.isNullOrEmpty() ? null : states?.join(','),
        districts: districts.isNullOrEmpty() ? null : districts?.join(','),
        roles: roles.isNullOrEmpty() ? null : roles?.join(','),
        name: name,
        limit: limit,
        page: page,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }

  @override
  Future<DataResponse> updateEmployee(
      {required String id, required UpsertEmployeeRequest request}) async {
    try {
      final response = await _employeeApiService.updateEmployee(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(
        e,
      );
    }
  }
}
