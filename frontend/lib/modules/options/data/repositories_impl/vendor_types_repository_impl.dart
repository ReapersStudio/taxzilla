import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/vendor_type_api_service.dart';
import 'package:taxzilla_app/modules/options/data/model/request/upsert_vendor_type_request.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type_data.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/vendor_types_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class VendorTypesRepositoryImpl implements VendortypesRepository {
  final VendorTypeApiService _vendorTypeApiService;

  VendorTypesRepositoryImpl(this._vendorTypeApiService);

  @override
  Future<DataResponse<VendorType>> createVendorType(
      UpsertVendorTypeRequest request) async {
    try {
      final response = await _vendorTypeApiService.createVendorType(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<VendorType>> deactivateVendorType(String id) async {
    try {
      final response = await _vendorTypeApiService.deactivateVendorType(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<VendorType>> activateVendorType(String id) async {
    try {
      final response = await _vendorTypeApiService.activateVendorType(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<VendorType>> getVendorTypeDetailsById(String id) async {
    try {
      final response = await _vendorTypeApiService.getVendorTypeDetailsById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<VendorTypeData>> getVendorTypes({
    List<String>? createdBy,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  }) async {
    try {
      final response = await _vendorTypeApiService.getVendorTypes(
        createdBy: createdBy.isNullOrEmpty() ? null : createdBy!.join(','),
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
        name: name,
        limit: limit,
        page: page,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<VendorType>> updateVendorType(
      {required String id, required UpsertVendorTypeRequest request}) async {
    try {
      final response =
          await _vendorTypeApiService.updateVendorType(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
