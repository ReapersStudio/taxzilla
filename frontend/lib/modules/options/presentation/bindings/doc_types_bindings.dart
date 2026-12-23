import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/data/data_sources/remote/doc_type_api_service.dart';
import 'package:taxzilla_app/modules/options/data/repositories_impl/doc_type_repository_impl.dart';
import 'package:taxzilla_app/modules/options/domain/repositories/doc_type_repository.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/doc_type/doc_type_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/usecases/doc_type/doc_type_usecase_impl.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/doc_types_controller.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/doc_types_dropdown_controller.dart';

class DocTypesBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<DocTypeApiService>(
      () => DocTypeApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DocTypeRepository>(
      () => DocTypeRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DocTypeUsecase>(
      () => DocTypeUsecaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DocTypesController>(
      () => DocTypesController(
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<DocTypesDropdownController>(
      () => DocTypesDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
