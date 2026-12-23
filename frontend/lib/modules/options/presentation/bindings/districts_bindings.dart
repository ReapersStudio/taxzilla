import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/districts_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/districts_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/districts_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/districts/districts_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/districts/districts_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/districts_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/districts_dropdown_controller.dart';

class DistrictsBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<DistrictsApiService>(
      () => DistrictsApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DistrictsRepository>(
      () => DistrictsRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DistrictsUsecase>(
      () => DistrictsUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DistrictsController>(
      () => DistrictsController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<DistrictsDropdownController>(
      () => DistrictsDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
