import 'package:get/get.dart';
import 'package:taxzilla_app/modules/passwords/data/data_source/password_sites_api_service.dart';
import 'package:taxzilla_app/modules/passwords/data/repositories_impl/password_site_repository_impl.dart';
import 'package:taxzilla_app/modules/passwords/domain/repositories/password_site_repository.dart';
import 'package:taxzilla_app/modules/passwords/domain/usecase/password_site/password_site_usecase.dart';
import 'package:taxzilla_app/modules/passwords/domain/usecase/password_site/password_site_usecase_impl.dart';
import 'package:taxzilla_app/modules/passwords/presentation/controllers/password_sites_controller.dart';
import 'package:taxzilla_app/modules/passwords/presentation/controllers/password_sites_dropdown_controller.dart';

class PasswordSitesBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PasswordSitesApiService>(
      () => PasswordSitesApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<PasswordSiteRepository>(
      () => PasswordSiteRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<PasswordSiteUsecase>(
      () => PasswordSiteUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<PasswordSitesController>(
      () => PasswordSitesController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<PasswordSitesDropdownController>(
      () => PasswordSitesDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
