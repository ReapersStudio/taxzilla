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

class EmployeesDropdownController extends GetxController {
  final EmployeesUsecase _employeesUsecase;

  RxList<FilterUserData> employees = <FilterUserData>[].obs;
  RxList<FilterUserData> cros = <FilterUserData>[].obs;
  RxList<FilterUserData> administrators = <FilterUserData>[].obs;
  RxBool isFetchingEmployees = false.obs;
  RxBool isFetchingEmployeesWithRoles = false.obs;

  RxBool isInitializing = false.obs;

  RxInt totalEmployees = 0.obs;
  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  List<FilterUserData> employeesData(List<UserRole>? roles) {
    if (roles == null) return employees;
    if (roles.isAdministration) return administrators;
    if (roles.isCRO) return cros;

    return employees;
  }

  EmployeesDropdownController(this._employeesUsecase);

  Future<List<FilterUserData>> getEmployeesWithRoles(
      List<UserRole>? roles) async {
    final startTime = DateTime.now();
    while (isFetchingEmployeesWithRoles.value) {
      if (DateTime.now().difference(startTime) > const Duration(seconds: 5)) {
        break;
      }
      await Future.delayed(100.milliseconds);
    }

    isFetchingEmployees.value = false;
    isFetchingEmployeesWithRoles.value = true;

    return await getEmployees(roles: roles);
  }

  Future<List<FilterUserData>> getEmployees({
    String? name,
    int limit = 100,
    bool isFromDropdown = false,
    List<UserRole>? roles,
  }) async {
    if (isFetchingEmployees.value) return [];

    if (!isFromDropdown && !isFetchingEmployees.value) {
      isFetchingEmployees.value = true;
    }

    final DataResponse<UsersData> response =
        await _employeesUsecase.getEmployees(
      sortOrder: 'asc',
      sortBy: SortBy.nameBy.id,
      isActive: true,
      limit: limit,
      page: 1,
      name: name.isNullOrEmpty ? null : name,
      roles: roles?.map((e) => e.id).toList(),
    );

    if (response.data?.items != null) {
      List<FilterUserData> list =
          (response.data!.items!).toFilterUserData(UserType.employee);
      (roles ?? []).isAdministration
          ? addToAdministrators(list)
          : (roles ?? []).isCRO
              ? addToCROs(list)
              : addToEmployees(list);
    }

    totalEmployees.value = response.data?.total ?? 0;
    isFetchingEmployees.value = false;
    isFetchingEmployeesWithRoles.value = false;

    return (response.data!.items!).toFilterUserData(UserType.employee);
  }

  void onChangeEmployeeDropdown(String? value, List<UserRole>? roles) {
    _debouncer.call(() => getEmployees(name: value, roles: roles));
  }

  void addToEmployees(List<FilterUserData>? list) {
    if (list.isNullOrEmpty()) return;

    for (var employee in list!) {
      if (employees.any((e) => e.id == employee.id)) continue;
      employees.add(employee);
    }
    isFetchingEmployees.value = false;
  }

  void addToAdministrators(List<FilterUserData>? list) {
    if (list.isNullOrEmpty()) return;

    for (var employee in list!) {
      if (administrators.any((e) => e.id == employee.id)) continue;
      administrators.add(employee);
    }
    isFetchingEmployees.value = false;
  }

  void addToCROs(List<FilterUserData>? list) {
    if (list.isNullOrEmpty()) return;

    for (var employee in list!) {
      if (cros.any((e) => e.id == employee.id)) continue;
      cros.add(employee);
    }
    isFetchingEmployees.value = false;
  }

  Future<void> getEmployee({String? id}) async {
    if (id == null) return;

    final DataResponse<Employee> response =
        await _employeesUsecase.getEmployeeDetailsById(id);

    if (response.data != null) {
      addToEmployees([response.data!.toFilterUserData!]);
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
      employee = employees.firstWhereOrNull((e) => e.id == id);
      if (employee != null) return employee;

      if (attempt == maxRetries) break;
      await getEmployee(id: id);

      attempt++;
    }

    return employee;
  }

  Future<FilterUserData?> getEmployeeFromName(String? name) async {
    if (name == null) return null;

    int maxRetries = 1;
    int attempt = 0;

    FilterUserData? employee;

    while (attempt <= maxRetries) {
      employee = employees.firstWhereOrNull(
          (e) => e.name.toLowerCase() == name.trim().toLowerCase());
      if (employee != null) return employee;

      if (attempt == maxRetries) break;
      if (employees.length < totalEmployees.value) {
        await getEmployees(isFromDropdown: true, limit: totalEmployees.value);
      }

      attempt++;
    }

    return employee;
  }

  void clear() {
    isFetchingEmployees.value = false;
  }
}
