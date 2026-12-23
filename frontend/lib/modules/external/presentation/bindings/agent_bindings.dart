import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/data/data_source/agent_api_service.dart';
import 'package:taxzilla_app/modules/external/data/repositories_impl/agent_repository_impl.dart';
import 'package:taxzilla_app/modules/external/domain/repositories/agent_repository.dart';
import 'package:taxzilla_app/modules/external/domain/usecases/agent/agent_usecase.dart';
import 'package:taxzilla_app/modules/external/domain/usecases/agent/agent_usecase_impl.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agent_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agents_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agents_dropdown_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/create_agent_controller.dart';

class AgentBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AgentApiService>(
      () => AgentApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AgentsRepository>(
      () => AgentRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AgentUsecase>(
      () => AgentUsecaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<AgentController>(
      () => AgentController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<AgentsController>(
      () => AgentsController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<AgentsDropdownController>(
      () => AgentsDropdownController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<CreateAgentController>(
      () => CreateAgentController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
