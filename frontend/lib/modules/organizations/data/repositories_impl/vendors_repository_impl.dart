import 'package:dio/dio.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/vendor_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/create_vendor_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/update_vendor_request.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/vendors_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/request/convert_to_user_request.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';

class VendorsRepositoryImpl implements VendorsRepository {
  final VendorApiService _vendorApiService;

  VendorsRepositoryImpl(this._vendorApiService);

  @override
  Future<DataResponse<UserData>> createVendor(
      CreateVendorRequest request) async {
    try {
      final response = await _vendorApiService.createVendor(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> deactivateVendor(String id) async {
    try {
      final response = await _vendorApiService.deactivateVendor(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> activateVendor(String id) async {
    try {
      final response = await _vendorApiService.activateVendor(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<UserData>> getVendorDetailsById(String id) async {
    try {
      final response = await _vendorApiService.getVendorById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<UsersData>> getVendors({
    List<String>? countries,
    List<String>? states,
    List<String>? districts,
    List<String>? createdBy,
    List<String>? referredBy,
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    String? name,
    int? limit,
    int? page,
  }) async {
    try {
      final response = await _vendorApiService.getVendors(
        countries: countries.isNullOrEmpty() ? null : countries!.join(','),
        createdBy: createdBy.isNullOrEmpty() ? null : createdBy!.join(','),
        districts: districts.isNullOrEmpty() ? null : districts!.join(','),
        referredBy: referredBy.isNullOrEmpty() ? null : referredBy!.join(','),
        states: states.isNullOrEmpty() ? null : states!.join(','),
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
  Future<DataResponse<UserData>> updateVendor(
      {required String id, required UpdateVendorRequest request}) async {
    try {
      final response = await _vendorApiService.updateVendor(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> createVendorForUser(ConvertToUserRequest request) async {
    try {
      final response = await _vendorApiService.createVendorForUser(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
