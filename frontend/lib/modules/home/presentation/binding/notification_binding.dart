import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<NotificationController>(
      () => NotificationController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
