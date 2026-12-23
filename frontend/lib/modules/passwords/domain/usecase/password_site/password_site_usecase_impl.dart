import 'package:taxzilla_app/modules/passwords/data/model/request/upsert_password_site_request.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_sites_data.dart';
import 'package:taxzilla_app/modules/passwords/domain/repositories/password_site_repository.dart';
import 'package:taxzilla_app/modules/passwords/domain/usecase/password_site/password_site_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class PasswordSiteUsecaseImpl implements PasswordSiteUsecase {
  final PasswordSiteRepository _passwordSiteRepository;

  PasswordSiteUsecaseImpl(this._passwordSiteRepository);

  @override
  Future<DataResponse<PasswordSite>> createPasswordSite({
    required String title,
    required String url,
    int? expiresInDays,
  }) async {
    UpsertPasswordSiteRequest request = UpsertPasswordSiteRequest(
        title: title, url: url, expiresInDays: expiresInDays);
    return await _passwordSiteRepository.createPasswordSite(request);
  }

  @override
  Future<DataResponse<PasswordSite>> deactivatePasswordSite(String id) async {
    return await _passwordSiteRepository.deactivatePasswordSite(id);
  }

  @override
  Future<DataResponse<PasswordSite>> activatePasswordSite(String id) async {
    return await _passwordSiteRepository.activatePasswordSite(id);
  }

  @override
  Future<DataResponse<PasswordSite>> getPasswordSiteDetailsById(
      String id) async {
    return await _passwordSiteRepository.getPasswordSiteDetailsById(id);
  }

  @override
  Future<DataResponse<PasswordSitesData>> getPasswordSites({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    int? limit,
    int? page,
  }) async {
    return await _passwordSiteRepository.getPasswordSites(
      isActive: isActive,
      sortBy: sortBy,
      sortOrder: sortOrder,
      limit: limit,
      page: page,
    );
  }

  @override
  Future<DataResponse<PasswordSite>> updatePasswordSite({
    required String id,
    required String title,
    required String url,
    int? expiresInDays,
  }) async {
    UpsertPasswordSiteRequest request = UpsertPasswordSiteRequest(
        title: title, url: url, expiresInDays: expiresInDays);

    return await _passwordSiteRepository.updatePasswordSite(
        id: id, request: request);
  }
}
