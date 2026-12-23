import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/sub_industries_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_sub_industry_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/sub_industry_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class SubIndustryRepositoryImpl implements SubIndustryRepository {
  final SubIndustriesApiService _subIndustriesApiService;
  SubIndustryRepositoryImpl(this._subIndustriesApiService);

  @override
  Future<DataResponse<List<SubIndustry>>> getSubIndustries({
    List<String>? industries,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final response = await _subIndustriesApiService.getSubIndustries(
        industries: industries.isNullOrEmpty() ? null : industries?.join(','),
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
  Future<DataResponse> createSubIndustry(
      UpsertSubIndustryRequest request) async {
    try {
      final response =
          await _subIndustriesApiService.createSubIndustry(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> activateSubIndustry(String id) async {
    try {
      final response = await _subIndustriesApiService.activateSubIndustry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> deactivateSubIndustry(String id) async {
    try {
      final response = await _subIndustriesApiService.deactivateSubIndustry(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<SubIndustry>> getSubIndustryDetailsById(String id) async {
    try {
      final response = await _subIndustriesApiService.getSubIndustryById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateSubIndustry(
      {required String id, required UpsertSubIndustryRequest request}) async {
    try {
      final response =
          await _subIndustriesApiService.updateSubIndustry(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
