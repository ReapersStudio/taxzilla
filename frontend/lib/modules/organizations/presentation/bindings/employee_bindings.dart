import 'package:get/get.dart';
import 'package:taxzilla_app/modules/users/presentation/bindings/users_binding.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/employee_basic_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/permission_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_controller.dart';
import 'package:taxzilla_app/shared/data/data_source/profile_picture_service.dart';

class EmployeeBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    UsersBindings().dependencies();
    PermissionBindings().dependencies();
    EmployeeBasicBindings().dependencies();

    Get.lazyPut<ProfilePictureService>(
      () => ProfilePictureService(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<EmployeesController>(
      () => EmployeesController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<EmployeeController>(
      () => EmployeeController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
