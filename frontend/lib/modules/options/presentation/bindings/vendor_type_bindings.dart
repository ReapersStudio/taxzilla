import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/vendor_type_api_service.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/vendor_types_controller.dart';

import 'package:taxzilla_app/modules/options/data/repositories_impl/vendor_types_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/vendor_types_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/vendor_types/vendor_types_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/vendor_types/vendor_types_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/vendor_types_dropdown_controller.dart';

class VendorTypeBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<VendorTypeApiService>(
      () => VendorTypeApiService(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendortypesRepository>(
      () => VendorTypesRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendorTypesUsecase>(
      () => VendorTypesUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendorTypesController>(
      () => VendorTypesController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendorTypesDropdownController>(
      () => VendorTypesDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
