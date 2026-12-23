import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/states_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/states_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/states_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/state/states_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/state/states_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/states_dropdown_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/states_controller.dart';

class StatesBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<StatesApiService>(
      () => StatesApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<StatesRepository>(
      () => StatesRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<StatesUsecase>(
      () => StatesUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<StatesController>(
      () => StatesController(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<StatesDropdownController>(
      () => StatesDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
