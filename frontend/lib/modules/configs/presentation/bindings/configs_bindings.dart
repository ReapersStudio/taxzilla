import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/data/data_source/configs_api_service.dart';
import 'package:taxzilla_app/modules/configs/data/repositories_impl/configs_repository_impl.dart';
import 'package:taxzilla_app/modules/configs/domain/repositories/configs_repository.dart';
import 'package:taxzilla_app/modules/configs/domain/usecases/configs_usecase.dart';
import 'package:taxzilla_app/modules/configs/domain/usecases/configs_usecase_impl.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_quote_tab_controller.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_roles_tab_controller.dart';

class ConfigsBindings extends Bindings {
  @override
  void dependencies() {
    Get.put<ConfigsApiService>(
      ConfigsApiService(Get.find()),
      permanent: true,
    );

    Get.put<ConfigsRepository>(
      ConfigsRepositoryImpl(Get.find()),
      permanent: true,
    );
    Get.put<ConfigsUsecase>(
      ConfigsUsecaseImpl(Get.find()),
      permanent: true,
    );

    Get.put<ConfigsController>(
      ConfigsController(
        Get.find(),
        Get.find(),
      ),
      permanent: true,
    );

    Get.put<ConfigsQuoteTabController>(
      ConfigsQuoteTabController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      permanent: true,
    );

    Get.put<ConfigsRolesTabController>(
      ConfigsRolesTabController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      permanent: true,
    );
  }
}
