import 'package:get/get.dart';
import 'package:taxzilla_app/modules/enquiry/data/data_source/enquiries_api_service.dart';
import 'package:taxzilla_app/modules/enquiry/data/repositories_impl.dart/enquiries_repository_impl.dart';
import 'package:taxzilla_app/modules/enquiry/domain/repositories/enquiries_repository.dart';
import 'package:taxzilla_app/modules/enquiry/domain/usecases/enquiries_usecase.dart';
import 'package:taxzilla_app/modules/enquiry/domain/usecases/enquiries_usecase_impl.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/create_enquiry_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiries_controller.dart';
import 'package:taxzilla_app/modules/enquiry/presentation/controller/enquiry_controller.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class EnquiryBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EnquiriesApiService>(
      () => EnquiriesApiService(Get.find(), baseUrl: ApiRoutes.baseUrl),
      fenix: true,
    );

    Get.lazyPut<EnquiriesRepository>(
      () => EnquiriesRepositoryImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<EnquiriesUsecase>(
      () => EnquiriesUseCaseImpl(Get.find()),
      fenix: true,
    );

    Get.lazyPut<EnquiriesController>(
      () => EnquiriesController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<CreateEnquiryController>(
      () => CreateEnquiryController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<EnquiryController>(
      () => EnquiryController(
        Get.find(),
        Get.find(),
        Get.find(),
        Get.find(),
      ),
      fenix: true,
    );
  }
}
