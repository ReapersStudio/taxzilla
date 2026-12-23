import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/bindings/employee_basic_bindings.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/cros_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employees_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/pros_dropdown_controller.dart';

class EmployeeDropdownBindings extends Bindings {
  @override
  void dependencies() async {
    EmployeeBasicBindings().dependencies();

    Get.lazyPut<EmployeesDropdownController>(
      () => EmployeesDropdownController(Get.find()),
      fenix: true,
    );

    Get.lazyPut<CrosDropdownController>(
      () => CrosDropdownController(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ProsDropdownController>(
      () => ProsDropdownController(Get.find()),
      fenix: true,
    );
  }
}
