import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/sub_industries_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/sub_industries_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/sub_industry_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/sub_industry/sub_industry_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/sub_industry/sub_industry_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/sub_industries_dropdown_controller.dart';

class SubIndustryBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubIndustriesApiService>(
      () => SubIndustriesApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<SubIndustryRepository>(
      () => SubIndustryRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<SubIndustryUsecase>(
      () => SubIndustryUseCaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<SubIndustriesDropdownController>(
      () => SubIndustriesDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
