import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/countries_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/countries_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/countries_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/countries/countries_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/countries/countries_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/countries_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/countries_dropdown_controller.dart';

class CountriesBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<CountriesApiService>(
      () => CountriesApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<CountriesRepository>(
      () => CountriesRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<CountriesUseCase>(
      () => CountriesUseCaseImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<CountriesController>(
      () => CountriesController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<CountriesDropdownController>(
      () => CountriesDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
