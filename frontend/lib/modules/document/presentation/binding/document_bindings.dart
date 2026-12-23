import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/data/data_source/create_document_service.dart';
import 'package:taxzilla_app/modules/document/data/data_source/document_api_service.dart';
import 'package:taxzilla_app/modules/document/data/repositories_impl/documents_repository_impl.dart';
import 'package:taxzilla_app/modules/document/domain/repositories/documents_repository.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase.dart';
import 'package:taxzilla_app/modules/document/domain/usecases/documents_usecase_impl.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/create_document_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/documents_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/folder_controller.dart';
import 'package:taxzilla_app/modules/document/presentation/controllers/view_document_controller.dart';

class DocumentBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CreateDocumentService>(
      () => CreateDocumentService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DocumentApiService>(
      () => DocumentApiService(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DocumentsRepository>(
      () => DocumentsRepositoryImpl(Get.find(), Get.find()),
      fenix: true,
    );
    Get.lazyPut<DocumentsUsecase>(
      () => DocumentsUsecaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<DocumentsController>(
      () => DocumentsController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<FolderController>(
      () => FolderController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<CreateDocumentController>(
      () => CreateDocumentController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<ViewDocumentController>(
      () => ViewDocumentController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
