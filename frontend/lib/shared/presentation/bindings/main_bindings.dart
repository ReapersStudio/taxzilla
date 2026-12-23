import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/bindings/auth_bindings.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/networks/dio_manager.dart';
import 'package:taxzilla_app/modules/configs/presentation/bindings/configs_bindings.dart';

class MainBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.put<EventService>(EventService(), permanent: true);
    Get.put<DioManager>(DioManager(), permanent: true);
    Get.put<Dio>(Get.find<DioManager>().dio, permanent: true);
    ConfigsBindings().dependencies();
    AuthBindings().dependencies();
  }
}
