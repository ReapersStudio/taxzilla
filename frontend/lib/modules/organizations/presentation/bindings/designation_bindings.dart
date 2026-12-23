import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/designation_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/repositories_impl/designations_repository_impl.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/designations_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/designations/designations_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/designations/designations_usecase_impl.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designation_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designations_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designations_dropdown_controller.dart';

class DesignationBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<DesignationApiService>(
      () => DesignationApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DesignationsRespository>(
      () => DesignationRespositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DesignationsUsecase>(
      () => DesignationsUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DesignationsController>(
      () => DesignationsController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DesignationController>(
      () => DesignationController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<DesignationsDropdownController>(
      () => DesignationsDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
