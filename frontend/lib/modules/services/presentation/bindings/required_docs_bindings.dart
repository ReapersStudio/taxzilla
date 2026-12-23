import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/data/data_source/required_docs_api_service.dart';
import 'package:taxzilla_app/modules/services/data/repositories_impl/required_docs_repository_impl.dart';
import 'package:taxzilla_app/modules/services/domain/repositories/required_docs_repository.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/required_docs/required_docs_usecase.dart';
import 'package:taxzilla_app/modules/services/domain/usecases/required_docs/required_docs_usecase_impl.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/required_docs_controller.dart';

class RequiredDocsBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RequiredDocsApiService>(
      () => RequiredDocsApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<RequiredDocsRepository>(
      () => RequiredDocsRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<RequiredDocsUsecase>(
      () => RequiredDocsUsecaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<RequiredDocsController>(
      () => RequiredDocsController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
