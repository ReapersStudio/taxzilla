import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/branch_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/repositories_impl/branches_repository_impl.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/branches_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/branches/branches_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/branches/branches_usecase_impl.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branch_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branches_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branches_dropdown_controller.dart';

class BranchBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<BranchApiService>(
      () => BranchApiService(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<BranchesRepository>(
      () => BranchesRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<BranchesUsecase>(
      () => BranchesUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<BranchesController>(
      () => BranchesController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<BranchController>(
      () => BranchController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<BranchesDropdownController>(
      () => BranchesDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
