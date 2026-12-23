import 'package:get/get.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_site.dart';
import 'package:taxzilla_app/modules/passwords/domain/entities/password_sites_data.dart';
import 'package:taxzilla_app/modules/passwords/domain/usecase/password_site/password_site_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class PasswordSitesDropdownController extends GetxController {
  final PasswordSiteUsecase _passwordSiteUsecase;

  RxList<PasswordSite> passwordSites = <PasswordSite>[].obs;
  RxBool isFetchingPasswordSites = false.obs;

  PasswordSitesDropdownController(this._passwordSiteUsecase);

  @override
  void onInit() {
    super.onInit();

    getPasswordSites();
  }

  Future<void> getPasswordSites() async {
    if (isFetchingPasswordSites.value) return;

    isFetchingPasswordSites.value = true;

    final DataResponse<PasswordSitesData> response =
        await _passwordSiteUsecase.getPasswordSites(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
    );

    if (response.status.isNotSuccess) {
      isFetchingPasswordSites.value = false;
      return;
    }

    isFetchingPasswordSites.value = false;
    passwordSites.value = response.data?.items ?? [];
  }

  PasswordSite? getPasswordSiteFromId(String? id) {
    return passwordSites.firstWhereOrNull((e) => e.id == id);
  }
}
