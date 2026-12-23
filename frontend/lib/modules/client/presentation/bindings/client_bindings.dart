import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/data/data_sources/remote/clients_api_service.dart';
import 'package:taxzilla_app/modules/client/data/repository_impl/client_repository_impl.dart';
import 'package:taxzilla_app/modules/client/domain/repository/client_repository.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/clients_usecase.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/clients_usecase_impl.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/clients_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/clients_dropdown_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/create_client_controller.dart';
import 'package:taxzilla_app/modules/users/presentation/bindings/users_binding.dart';

class ClientBindings extends Bindings {
  @override
  void dependencies() async {
    UsersBindings().dependencies();

    Get.lazyPut<ClientsApiService>(
      () => ClientsApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ClientRepository>(
      () => ClientRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ClientsUsecase>(
      () => ClientsUsecaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<ClientsController>(
      () => ClientsController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<ClientController>(
      () => ClientController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<CreateClientController>(
      () => CreateClientController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<ClientsDropdownController>(
      () => ClientsDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
