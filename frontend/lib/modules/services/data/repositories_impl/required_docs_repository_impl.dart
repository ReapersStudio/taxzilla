import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/services/data/data_source/required_docs_api_service.dart';
import 'package:taxzilla_app/modules/services/data/model/request/required_docs/delete_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/required_docs/upsert_required_doc_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/required_docs/required_docs_data.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/required_docs_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class RequiredDocsRepositoryImpl implements RequiredDocsRepository {
  final RequiredDocsApiService _requiredDocsApiService;

  RequiredDocsRepositoryImpl(this._requiredDocsApiService);

  @override
  Future<DataResponse<RequiredDocsData>> addRequiredDoc(String serviceId,
      {required UpsertRequiredDocRequest request}) async {
    try {
      final response =
          await _requiredDocsApiService.addRequiredDoc(serviceId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<RequiredDocsData>> deleteRequiredDoc(String serviceId,
      {required DeleteRequiredDocRequest request}) async {
    try {
      final response =
          await _requiredDocsApiService.removeRequiredDoc(serviceId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<RequiredDocsData>> getRequiredDocs(
      String serviceId) async {
    try {
      final response = await _requiredDocsApiService.getRequiredDocs(serviceId);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<RequiredDocsData>> updateRequiredDoc(String serviceId,
      {required UpsertRequiredDocRequest request}) async {
    try {
      final response =
          await _requiredDocsApiService.updateRequiredDoc(serviceId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
