import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/permission_controller.dart';
import 'package:taxzilla_app/modules/permission/data/data_source/permissions_api_service.dart';
import 'package:taxzilla_app/modules/permission/data/repositories_impl/permissions_repository_impl.dart';
import 'package:taxzilla_app/modules/permission/domain/repositories/permissions_repository.dart';
import 'package:taxzilla_app/modules/permission/domain/usecases/permissions_usecase.dart';
import 'package:taxzilla_app/modules/permission/domain/usecases/permissions_usecase_impl.dart';

class PermissionBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PermissionsApiService>(
      () => PermissionsApiService(
        Get.find(),
      ),
    );

    Get.lazyPut<PermissionsRepository>(
      () => PermissionsRepositoryImpl(
        Get.find(),
      ),
    );
    Get.lazyPut<PermissionsUsecase>(
      () => PermissionsUsecaseImpl(
        Get.find(),
      ),
    );

    Get.lazyPut<PermissionController>(
      () => PermissionController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
    );
  }
}
