import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/reasons_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/reason/upsert_reason_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/reasons_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class ReasonsRepositoryImpl implements ReasonsRepository {
  final ReasonsApiService _reasonsApiService;

  ReasonsRepositoryImpl(this._reasonsApiService);

  @override
  Future<DataResponse<List<Reason>>> getReasons({String? type}) async {
    try {
      final response = await _reasonsApiService.getReasons(type: type);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Reason>> createReason(
      {required UpsertReasonRequest request}) async {
    try {
      final response = await _reasonsApiService.createReason(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Reason>> deactivateReason(String id) async {
    try {
      final response = await _reasonsApiService.deactivateReason(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Reason>> getReasonById(String id) async {
    try {
      final response = await _reasonsApiService.getReasonById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Reason>> updateReason(
      {required String id, required UpsertReasonRequest request}) async {
    try {
      final response = await _reasonsApiService.updateReason(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
