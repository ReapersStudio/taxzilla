import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/data/data_sources/compliant_jobs_api_service.dart';
import 'package:taxzilla_app/modules/jobs/data/repositories_impl/compliant_jobs_repository_impl.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/compliant_jobs_repository.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/modules/tasks/data/data_source/tasks_api_service.dart';
import 'package:taxzilla_app/modules/tasks/data/repositories_impl/tasks_repository_impl.dart';
import 'package:taxzilla_app/modules/tasks/domain/repositories/tasks_repository.dart';
import 'package:taxzilla_app/modules/tasks/domain/use_cases/tasks_use_case.dart';
import 'package:taxzilla_app/modules/tasks/domain/use_cases/tasks_usecase_impl.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/create_task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/tasks_controller.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class TasksBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TasksApiService>(
      () => TasksApiService(Get.find(), baseUrl: ApiRoutes.baseUrl),
      fenix: true,
    );

    Get.lazyPut<TasksRepository>(
      () => TasksRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<TasksUseCase>(
      () => TasksUseCaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<CompliantJobsApiService>(
      () => CompliantJobsApiService(Get.find(), baseUrl: ApiRoutes.baseUrl),
      fenix: true,
    );

    Get.lazyPut<CompliantJobsRepository>(
      () => CompliantJobsRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<TasksController>(
      () => TasksController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<TaskController>(
      () => TaskController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<OngoingController>(
      () => OngoingController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<OngoingTaskController>(
      () => OngoingTaskController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<CreateTaskController>(
      () => CreateTaskController(
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
