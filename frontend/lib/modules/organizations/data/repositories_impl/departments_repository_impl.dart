import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/department_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_department_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/departments/department_response.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/departments/get_departments_response.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/departments_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DepartmentRepositoryImpl implements DepartmentsRepository {
  final DepartmentApiService _departmentApiService;

  DepartmentRepositoryImpl(this._departmentApiService);

  @override
  Future<DataResponse<Department>> createDepartment(
      UpsertDepartmentRequest request) async {
    try {
      final HttpResponse<DepartmentResponse> response =
          await _departmentApiService.createDepartment(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Department>> activateDepartment(String id) async {
    try {
      final HttpResponse<DepartmentResponse> response =
          await _departmentApiService.activateDepartment(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Department>> deactivateDepartment(String id) async {
    try {
      final HttpResponse<DepartmentResponse> response =
          await _departmentApiService.deactivateDepartment(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Department>> getDepartmentDetailsById(String id) async {
    try {
      final HttpResponse<DepartmentResponse> response =
          await _departmentApiService.getDepartmentById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<List<Department>>> getDepartments({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final HttpResponse<GetDepartmentsResponse> response =
          await _departmentApiService.getDepartments(
        isActive: isActive,
        sortOrder: sortOrder,
        sortBy: sortBy,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Department>> updateDepartment(
      {required String id, required UpsertDepartmentRequest request}) async {
    try {
      final HttpResponse<DepartmentResponse> response =
          await _departmentApiService.updateDepartment(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
