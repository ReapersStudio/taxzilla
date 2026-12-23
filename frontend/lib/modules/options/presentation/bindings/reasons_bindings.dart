import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/reasons_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/reasons_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/reasons_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/reason/reasons_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/reason/reasons_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_dropdown_controller.dart';

class ReasonsBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<ReasonsApiService>(
      () => ReasonsApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<ReasonsRepository>(
      () => ReasonsRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<ReasonsUsecase>(
      () => ReasonsUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<ReasonsController>(
      () => ReasonsController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<ReasonsDropdownController>(
      () => ReasonsDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
