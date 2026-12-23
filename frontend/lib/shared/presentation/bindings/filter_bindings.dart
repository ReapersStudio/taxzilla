import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/controller/users_filter_controller.dart';

class FilterBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UsersFilterController>(() => UsersFilterController());
  }
}
