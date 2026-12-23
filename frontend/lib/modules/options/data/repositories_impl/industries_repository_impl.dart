import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/industries_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_industry_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/industry_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class IndustryRepositoryImpl implements IndustryRepository {
  final IndustriesApiService _industriesApiService;
  IndustryRepositoryImpl(this._industriesApiService);

  @override
  Future<DataResponse<List<Industry>>> getIndustries({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final response = await _industriesApiService.getIndustries(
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
  Future<DataResponse<Industry>> createIndustry(
      UpsertIndustryRequest request) async {
    try {
      final response = await _industriesApiService.createIndustry(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Industry>> activateIndustry(String id) async {
    try {
      final response = await _industriesApiService.activateIndustry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Industry>> deactivateIndustry(String id) async {
    try {
      final response = await _industriesApiService.deactivateIndustry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Industry>> getIndustryDetailsById(String id) async {
    try {
      final response = await _industriesApiService.getIndustryById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Industry>> updateIndustry(
      {required String id, required UpsertIndustryRequest request}) async {
    try {
      final response = await _industriesApiService.updateIndustry(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
