import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/employee.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/employees/employees_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/domain/resources/enum/user_role.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class ProsDropdownController extends GetxController {
  final EmployeesUsecase _employeesUsecase;

  RxList<FilterUserData> pros = <FilterUserData>[].obs;
  RxBool isFetchingEmployees = false.obs;

  RxBool isInitializing = false.obs;

  RxInt totalEmployees = 0.obs;
  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  ProsDropdownController(this._employeesUsecase);

  @override
  void onInit() {
    super.onInit();
    getEmployees();
  }

  Future<void> getEmployees({
    String? name,
    int limit = 100,
  }) async {
    if (isFetchingEmployees.value) return;

    isFetchingEmployees.value = true;

    final DataResponse<UsersData> response =
        await _employeesUsecase.getEmployees(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      limit: limit,
      page: 1,
      name: name.isNullOrEmpty ? null : name,
    );

    if (response.data?.items != null) {
      List<FilterUserData> list =
          (response.data!.items!).toFilterUserData(UserType.employee);
      addToCROs(list);
    }

    totalEmployees.value = response.data?.total ?? 0;
    isFetchingEmployees.value = false;

    if (totalEmployees.value > limit) {
      await getEmployees(limit: totalEmployees.value);
    }
  }

  void onChangeEmployeeDropdown(String? value, List<UserRole>? roles) {
    _debouncer.call(() => getEmployees(name: value));
  }

  void addToCROs(List<FilterUserData>? list) {
    if (list.isNullOrEmpty()) return;

    for (var employee in list!) {
      if (pros.any((e) => e.id == employee.id)) continue;
      pros.add(employee);
    }
    isFetchingEmployees.value = false;
  }

  Future<void> getEmployee({String? id}) async {
    if (id == null) return;

    final DataResponse<Employee> response =
        await _employeesUsecase.getEmployeeDetailsById(id);

    if (response.data != null) {
      addToCROs([response.data!.toFilterUserData!]);
    }
  }

  Future<FilterUserData?> getEmployeeFromId(String? id) async {
    if (id == null) {
      return Future.delayed(
        2.seconds,
        () => null,
      );
    }

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? employee;

    while (attempt <= maxRetries) {
      employee = pros.firstWhereOrNull((e) => e.id == id);
      if (employee != null) return employee;

      if (attempt == maxRetries) break;
      await getEmployee(id: id);

      attempt++;
    }

    return employee;
  }

  Future<FilterUserData?> getProFromName(String? name) async {
    if (name == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? employee;

    while (attempt <= maxRetries) {
      employee = employeeFromName(name);

      if (employee != null) return employee;

      if (attempt == maxRetries) break;
      if (pros.length < totalEmployees.value) {
        await getEmployees(limit: totalEmployees.value);
      }

      attempt++;
    }

    return employee;
  }

  FilterUserData? employeeFromName(String? name) {
    return pros.firstWhereOrNull(
        (e) => e.name.toLowerCase() == name?.trim().toLowerCase());
  }

  void clear() {
    isFetchingEmployees.value = false;
  }
}
