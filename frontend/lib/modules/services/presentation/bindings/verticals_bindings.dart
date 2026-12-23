import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/data/data_source/verticals_api_service.dart';
import 'package:taxzilla_app/modules/services/data/repositories_impl/verticals_repository_impl.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/vertical_repository.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/vertical/vertical_usecase.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/vertical/vertical_usecase_impl.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/verticals_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/verticals_dropdown_controller.dart';

class VerticalBindings extends Bindings {
  @override
  void dependencies() async {
    Get.lazyPut<VerticalsApiService>(
      () => VerticalsApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<VerticalRepository>(
      () => VerticalRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<VerticalUsecase>(
      () => VerticalUseCaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<VerticalController>(
      () => VerticalController(Get.find()),
      fenix: true,
    );

    Get.lazyPut<VerticalsDropdownController>(
      () => VerticalsDropdownController(Get.find()),
      fenix: true,
    );
  }
}
