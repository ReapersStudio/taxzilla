import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/data/data_source/services_api_service.dart';
import 'package:taxzilla_app/modules/services/data/repositories_impl/service_repository_impl.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/service_repository.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/service/service_usecase_impl.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_pricing_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/services_dropdown_controller.dart';

class ServiceBindings extends Bindings {
  @override
  void dependencies() async {
    Get.lazyPut<ServicesApiService>(
      () => ServicesApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ServiceRepository>(
      () => ServiceRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ServiceUsecase>(
      () => ServiceUseCaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ServicesController>(
      () => ServicesController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<ServiceController>(
      () => ServiceController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
    );

    Get.lazyPut<ServicesDropdownController>(
      () => ServicesDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    
    Get.lazyPut<ServicePricingController>(
      () => ServicePricingController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
