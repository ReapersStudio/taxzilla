import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';

class DashboardBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<DashboardController>(
      () => DashboardController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
