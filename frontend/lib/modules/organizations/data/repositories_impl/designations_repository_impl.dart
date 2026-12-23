import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/designation_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_permission_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/designations_repository.dart';
import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DesignationRespositoryImpl implements DesignationsRespository {
  final DesignationApiService _designationApiService;

  DesignationRespositoryImpl(this._designationApiService);

  @override
  Future<DataResponse<Designation>> createDesignation(
      UpsertDesignationRequest request) async {
    try {
      final response = await _designationApiService.createDesignation(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Designation>> deactivateDesignation(String id) async {
    try {
      final response = await _designationApiService.deactivateDesignation(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Designation>> activateDesignation(String id) async {
    try {
      final response = await _designationApiService.activateDesignation(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Designation>> getDesignationDetailsById(String id) async {
    try {
      final response = await _designationApiService.getDesignationById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> applyDesignationPermissions(
      ApplyDesignationPermissionRequest request) async {
    try {
      final response =
          await _designationApiService.applyDesignationPermissions(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<List<Designation>>> getDesignations({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final response = await _designationApiService.getDesignations(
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
  Future<DataResponse<Designation>> updateDesignation(
      {required String id, required UpsertDesignationRequest request}) async {
    try {
      final response =
          await _designationApiService.updateDesignation(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Designation>> updateDesignationPermission(
      {required String id, required UpdatePermissionRequest request}) async {
    try {
      final response =
          await _designationApiService.updateDesignationPermission(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
