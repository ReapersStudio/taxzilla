import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_sites_data.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class PasswordSiteUsecase {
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

  Future<DataResponse<PasswordSite>> createPasswordSite({
    required String title,
    required String url,
    int? expiresInDays,
  });

  Future<DataResponse<PasswordSite>> updatePasswordSite({
    required String id,
    required String title,
    required String url,
    int? expiresInDays,
  });
}
