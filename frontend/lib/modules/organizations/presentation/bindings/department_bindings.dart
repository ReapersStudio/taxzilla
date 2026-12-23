import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/department_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/repositories_impl/departments_repository_impl.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/departments_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/departments/departments_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/departments/departments_usecase_impl.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/departments_dropdown_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/departments_controller.dart';

class DepartmentBindings extends Bindings {
  @override
  Future<void> dependencies() async {
    Get.lazyPut<DepartmentApiService>(
      () => DepartmentApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DepartmentsRepository>(
      () => DepartmentRepositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DepartmentsUsecase>(
      () => DepartmentsUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<DepartmentsController>(
      () => DepartmentsController(
        Get.find(),
      ),
      fenix: true,
    );

    Get.lazyPut<DepartmentsDropdownController>(
      () => DepartmentsDropdownController(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
