import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/bindings/sub_industry_bindings.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/industries_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/industries_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/industry_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/industry/industry_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/industry/industry_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industries_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industries_dropdown_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industry_detail_controller.dart';

class IndustryBindings extends Bindings {
  @override
  void dependencies() {
    SubIndustryBindings().dependencies();

    Get.lazyPut<IndustriesApiService>(
      () => IndustriesApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IndustryRepository>(
      () => IndustryRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IndustryUsecase>(
      () => IndustryUseCaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<IndustryDetailController>(
      () => IndustryDetailController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<IndustriesController>(
      () => IndustriesController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<IndustriesDropdownController>(
      () => IndustriesDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
