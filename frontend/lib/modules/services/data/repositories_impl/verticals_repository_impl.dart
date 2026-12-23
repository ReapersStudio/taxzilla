import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/services/data/data_source/verticals_api_service.dart';
import 'package:taxzilla_app/modules/services/data/model/request/upsert_vertical_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/vertical_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class VerticalRepositoryImpl implements VerticalRepository {
  final VerticalsApiService _verticalsApiService;
  VerticalRepositoryImpl(this._verticalsApiService);

  @override
  Future<DataResponse<List<Vertical>>> getVerticals({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final response = await _verticalsApiService.getVerticals(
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
  Future<DataResponse<Vertical>> createVertical(
      UpsertVerticalRequest request) async {
    try {
      final response = await _verticalsApiService.createVertical(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Vertical>> activateVertical(String id) async {
    try {
      final response = await _verticalsApiService.activateVertical(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Vertical>> deactivateVertical(String id) async {
    try {
      final response = await _verticalsApiService.deactivateVertical(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Vertical>> getVerticalDetailsById(String id) async {
    try {
      final response = await _verticalsApiService.getVerticalById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Vertical>> updateVertical(
      {required String id, required UpsertVerticalRequest request}) async {
    try {
      final response = await _verticalsApiService.updateVertical(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
