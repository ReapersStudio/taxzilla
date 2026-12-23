import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/doc_type_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_doc_type_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/doc_type_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DocTypeRepositoryImpl implements DocTypeRepository {
  final DocTypeApiService _vendorTypeApiService;

  DocTypeRepositoryImpl(this._vendorTypeApiService);

  @override
  Future<DataResponse<DocType>> createDocType(
      UpsertDocTypeRequest request) async {
    try {
      final response = await _vendorTypeApiService.createDocType(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<DocType>> deactivateDocType(String id) async {
    try {
      final response = await _vendorTypeApiService.deactivateDocType(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<DocType>> activateDocType(String id) async {
    try {
      final response = await _vendorTypeApiService.activateDocType(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<DocType>> getDocTypeDetailsById(String id) async {
    try {
      final response = await _vendorTypeApiService.getDocTypeDetailsById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<List<DocType>>> getDocTypes({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
  }) async {
    try {
      final response = await _vendorTypeApiService.getDocTypes(
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
        name: name,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<DocType>> updateDocType(
      {required String id, required UpsertDocTypeRequest request}) async {
    try {
      final response = await _vendorTypeApiService.updateDocType(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
