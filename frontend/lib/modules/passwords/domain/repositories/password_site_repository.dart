import 'package:taxzilla_app/modules/passwords/data/model/request/upsert_password_site_request.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_sites_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class PasswordSiteRepository {
  Future<DataResponse<PasswordSitesData>> getPasswordSites({
    bool? isActive,
    String? sortOrder,
    String? sortBy,
    int? limit,
    int? page,
  });

  Future<DataResponse<PasswordSite>> getPasswordSiteDetailsById(String id);

  Future<DataResponse<PasswordSite>> deactivatePasswordSite(String id);

  Future<DataResponse<PasswordSite>> activatePasswordSite(String id);

  Future<DataResponse<PasswordSite>> createPasswordSite(
      UpsertPasswordSiteRequest request);

  Future<DataResponse<PasswordSite>> updatePasswordSite(
      {required String id, required UpsertPasswordSiteRequest request});
}
