import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_workers/utils/debouncer.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/departments/departments_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';

class DepartmentsDropdownController extends GetxController {
  final DepartmentsUsecase _departmentsUsecase;

  RxList<Department> departments = <Department>[].obs;
  RxBool isFetchingDepartments = false.obs;

  final Debouncer _debouncer = Debouncer(delay: 200.milliseconds);

  DepartmentsDropdownController(this._departmentsUsecase);

  @override
  void onInit() {
    super.onInit();
    getDepartments();
  }

  Future<void> getDepartments({String? name, int limit = 30}) async {
    isFetchingDepartments.value = true;

    final DataResponse<List<Department>> response =
        await _departmentsUsecase.getDepartments(
            sortOrder: 'asc', sortBy: SortBy.nameBy.id, isActive: true);

    departments.value = response.data ?? [];
    isFetchingDepartments.value = false;
  }

  void onChangeDepartmentDropdown(String? value) {
    _debouncer.call(() => getDepartments(name: value));
  }

  Department? getDepartmentFromId(String? id) {
    return departments.firstWhereOrNull((e) => e.id == id);
  }

  Department? getDepartmentFromName(String? name) {
    return departments.firstWhereOrNull((e) => e.name == name);
  }
}
