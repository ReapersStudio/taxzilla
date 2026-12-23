import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/vendor_type_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/vendor_types_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/vendor_types_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/vendor_types/vendor_types_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/vendor_types/vendor_types_usecase_impl.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/vendor_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/repositories_impl/vendors_repository_impl.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/vendors_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/vendors/vendors_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/vendors/vendors_usecase_impl.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendor_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendors_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendors_dropdown_controller.dart';

class VendorsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<VendorApiService>(
      () => VendorApiService(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendorsRepository>(
      () => VendorsRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendorsUsecase>(
      () => VendorsUsecaseImpl(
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

    Get.lazyPut<VendortypesRepository>(
      () => VendorTypesRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<VendorTypeApiService>(
      () => VendorTypeApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<VendorsController>(
      () => VendorsController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendorController>(
      () => VendorController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<VendorsDropdownController>(
      () => VendorsDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
