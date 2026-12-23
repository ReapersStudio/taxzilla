import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/data/data_sources/jobs_api_service.dart';
import 'package:taxzilla_app/modules/jobs/data/repositories_impl/jobs_repository_impl.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/jobs_repository.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/jobs_usecase.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/jobs_usecase_impl.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/create_job_controller.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/job_history_controller.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class JobsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<JobsApiService>(
      () => JobsApiService(Get.find(), baseUrl: ApiRoutes.baseUrl),
      fenix: true,
    );

    Get.lazyPut<JobsRepository>(
      () => JobsRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<JobsUsecase>(
      () => JobsUsecaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<CreateJobController>(
      () => CreateJobController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<JobHistoryController>(
      () => JobHistoryController(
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
