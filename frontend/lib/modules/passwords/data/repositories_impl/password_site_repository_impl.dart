import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/passwords/data/data_source/password_sites_api_service.dart';
import 'package:taxzilla_app/modules/passwords/data/model/request/upsert_password_site_request.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_sites_data.dart';
import 'package:taxzilla_app/modules/passwords/domain/repositories/password_site_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class PasswordSiteRepositoryImpl implements PasswordSiteRepository {
  final PasswordSitesApiService _passwordSitesApiService;

  PasswordSiteRepositoryImpl(this._passwordSitesApiService);

  @override
  Future<DataResponse<PasswordSite>> createPasswordSite(
      UpsertPasswordSiteRequest request) async {
    try {
      final response =
          await _passwordSitesApiService.createPasswordSite(request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<PasswordSite>> deactivatePasswordSite(String id) async {
    try {
      final response =
          await _passwordSitesApiService.deactivatePasswordSite(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<PasswordSite>> activatePasswordSite(String id) async {
    try {
      final response = await _passwordSitesApiService.activatePasswordSite(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<PasswordSite>> getPasswordSiteDetailsById(
      String id) async {
    try {
      final response =
          await _passwordSitesApiService.getPasswordSiteDetailsById(id);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<PasswordSitesData>> getPasswordSites({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    int? limit,
    int? page,
  }) async {
    try {
      final response = await _passwordSitesApiService.getPasswordSites(
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
        limit: limit,
        page: page,
      );
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<PasswordSite>> updatePasswordSite(
      {required String id, required UpsertPasswordSiteRequest request}) async {
    try {
      final response =
          await _passwordSitesApiService.updatePasswordSite(id, request);
      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
