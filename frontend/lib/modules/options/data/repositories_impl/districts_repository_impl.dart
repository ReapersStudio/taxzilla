import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/districts_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_district_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/districts_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class DistrictsRepositoryImpl implements DistrictsRepository {
  final DistrictsApiService _districtsApiService;

  DistrictsRepositoryImpl(this._districtsApiService);

  @override
  Future<DataResponse<List<District>>> getDistricts({
    List<String>? states,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
  }) async {
    try {
      final result = await _districtsApiService.getDistricts(
        states: states.isNullOrEmpty() ? null : states?.join(','),
        isActive: isActive,
        sortOrder: sortOrder,
        sortBy: sortBy,
      );
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<District>> getDistrictById({required String id}) async {
    try {
      final result = await _districtsApiService.getDistrictById(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<District>> deactivateDistrict(
      {required String id}) async {
    try {
      final result = await _districtsApiService.deactivateDistrict(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<District>> activateDistrict({required String id}) async {
    try {
      final result = await _districtsApiService.activateDistrict(id);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<District>> createDistrict(
      UpsertDistrictRequest request) async {
    try {
      final result = await _districtsApiService.createDistrict(request);
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<District>> updateDistrict(
      {required String id, required UpsertDistrictRequest request}) async {
    try {
      final result = await _districtsApiService.updateDistrict(
        id,
        request,
      );
      return DataResponse.fromHttpResponse(result);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
