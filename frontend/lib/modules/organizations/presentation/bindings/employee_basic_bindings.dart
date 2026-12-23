import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/data/data_sources/remote/employee_api_service.dart';
import 'package:taxzilla_app/modules/organizations/data/repositories_impl/employees_repository_impl.dart';
import 'package:taxzilla_app/modules/organizations/domain/repositories/employees_repository.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/employees/employees_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/employees/employees_usecase_impl.dart';

class EmployeeBasicBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmployeeApiService>(
      () => EmployeeApiService(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<EmployeesRespository>(
      () => EmployeesRespositoryImpl(
        Get.find(),
      ),
      fenix: true,
    );
    Get.lazyPut<EmployeesUsecase>(
      () => EmployeesUsecaseImpl(
        Get.find(),
      ),
      fenix: true,
    );
  }
}
