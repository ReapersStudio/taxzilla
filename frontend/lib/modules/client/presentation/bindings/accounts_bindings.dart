import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/data/data_sources/remote/accounts_api_service.dart';
import 'package:taxzilla_app/modules/client/data/repository_impl/accounts_repository_impl.dart';
import 'package:taxzilla_app/modules/client/domain/repository/accounts_repository.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/account/accounts_usecase.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/account/accounts_usecase_impl.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/accounts_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/accounts_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/profile_picture_service.dart';

class AccountsBindings extends Bindings {
  @override
  void dependencies() async {
    Get.lazyPut<AccountsApiService>(
      () => AccountsApiService(Get.find()),
      fenix: true,
    );
    Get.lazyPut<ProfilePictureService>(
      () => ProfilePictureService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AccountsRepository>(
      () => AccountsRepositoryImpl(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<AccountsUsecase>(
      () => AccountsUsecaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AccountsController>(
      () => AccountsController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<AccountController>(
      () => AccountController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<AccountsDropdownController>(
      () => AccountsDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
