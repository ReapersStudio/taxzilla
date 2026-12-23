import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/departments/departments_usecase.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/departments/widgets/activate_deactivate_department_dialog.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class DepartmentsController extends GetxController {
  final DepartmentsUsecase _departmentsUsecase;

  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  RxList<Department> departments = <Department>[].obs;
  RxBool isFetchingDepartments = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> departmentNameState = TextFieldState().obs;
  Rx<TextFieldState> codeState = TextFieldState().obs;
  Rx<TextFieldState> descriptionState = TextFieldState().obs;
  RxBool isNameEmpty = false.obs;
  RxBool isDescriptionEmpty = false.obs;
  RxBool isCreatingDepartment = false.obs;

  RxBool isEdit = false.obs;
  Rx<Department>? selectedDepartment;

  RxBool isActivatingOrDeactivating = false.obs;

  late PopoverController popoverController;
  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;
  RxBool isAscending = true.obs;

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  final Map<String, double> columnWidths = {
    'sno': 64,
    'name': double.nan,
    'code': double.nan,
    'totalEmployees': double.nan,
    'edit': double.nan,
    'active': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  DepartmentsController(this._departmentsUsecase);

  @override
  void onInit() {
    super.onInit();

    popoverController = PopoverController();
    getDepartments();
  }

  bool get _isFormValid {
    if (isCreatingDepartment.value) return false;

    if (departmentNameState.text.isEmpty) {
      departmentNameState.error(TrConstants.departmentNameCannotBeEmpty.tr);
      return false;
    }

    departmentNameState.clearError();

    if (codeState.text.isEmpty) {
      codeState.error(TrConstants.codeCannotBeEmpty.tr);
      return false;
    }

    codeState.clearError();
    return true;
  }

  Future<void> getDepartments() async {
    if (isFetchingDepartments.value) return;

    isFetchingDepartments.value = true;

    final DataResponse<List<Department>> response =
        await _departmentsUsecase.getDepartments(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
    );

    if (response.status.isNotSuccess) {
      isFetchingDepartments.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError(TrConstants.department.tr,
          message: response.message ?? 'Try again');
    }

    isFetchingDepartments.value = false;
    departments.value = response.data ?? [];
  }

  void createOrUpdateDepartment() {
    return isEdit.value ? updateDepartment() : createDepartment();
  }

  void createDepartment() async {
    if (!_isFormValid) return;

    isCreatingDepartment(true);

    final DataResponse<Department> response =
        await _departmentsUsecase.createDepartment(
      name: departmentNameState.text,
      description: descriptionState.text,
      code: codeState.text.toUpperCase(),
    );

    handleResponse(response);
  }

  void updateDepartment() async {
    if (selectedDepartment == null || !_isFormValid) return;

    isCreatingDepartment(true);

    final DataResponse<Department> response =
        await _departmentsUsecase.updateDepartment(
            id: selectedDepartment!.value.id,
            name: departmentNameState.text,
            description: descriptionState.text,
            code: codeState.text.toUpperCase());

    handleResponse(response);
  }

  void handleResponse(DataResponse<Department> response, {String? title}) {
    if (response.status.isNotSuccess) {
      isCreatingDepartment(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(
          title ??
              (isEdit.value
                  ? TrConstants.updateDepartment.tr
                  : TrConstants.createDepartment.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeDialog();
    closeEndDrawer();
    clear();
    getDepartments();
  }

  void closeDialog() {
    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }

  void selectDepartment(String departmentId) {
    Department? department = getDepartmentFromId(departmentId);

    if (department == null) return;

    openEndDrawer();
    setDepartment(department);
  }

  void onActivateDeactivate(String departmentId) {
    Department? department = getDepartmentFromId(departmentId);

    if (department == null) {
      isActivatingOrDeactivating.value = false;
      return;
    }

    Get.dialog(ActivateDeactivateDepartmentDialog(
      name: department.name ?? '',
      isActive: department.isActive == true,
      onConfirm: () => activateOrDeactivate(department),
    ));
  }

  void activateOrDeactivate(Department department) async {
    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse<Department> response = department.isActive == true
        ? await _departmentsUsecase.deactivateDepartment(department.id)
        : await _departmentsUsecase.activateDepartment(department.id);

    handleResponse(response,
        title: department.isActive == true
            ? TrConstants.activateDepartment.tr
            : TrConstants.deactivateDepartment.tr);
  }

  Department? getDepartmentFromId(String id) {
    if (departments.any((e) => e.id == id)) {
      return departments.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void setDepartment(Department department) {
    isEdit(true);
    departmentNameState.value.controller.text = department.name ?? '';
    codeState.value.controller.text = department.code ?? '';
    descriptionState.value.controller.text = department.description ?? '';

    if (selectedDepartment != null) {
      selectedDepartment!(department);
      return;
    }

    selectedDepartment = department.obs;
  }

  void onSortTypeChange(String? id) {
    if (id == null) return;
    if (sortByList.any((e) => e.id == id)) {
      SortBy? sortType = sortByList.firstWhereOrNull(
        (e) => e.id == id,
      );

      if (sortType == null) return;
      sortByTypeState.value.controller.text = sortType.name;
      selectedSortByType.value = sortType;
    }
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilter() {
    onPopOverClose();
    getDepartments();
  }

  void onChangedFilter(FilterType? value) {
    selectedStatusType.value = value;
  }

  void onFilterClear() {
    if (selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      selectedStatusType.value = FilterType.active;
      selectedSortByType.value = SortBy.nameBy;
      isAscending.value = true;

      return onFilter();
    }
    onPopOverClose();
  }

  void openEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void clear() {
    departmentNameState.clear();
    descriptionState.clear();
    codeState.clear();
    isCreatingDepartment(false);
    isEdit(false);
    isActivatingOrDeactivating(false);
    selectedDepartment = null;
  }

  void onPopOverClose() {
    popoverController.close();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
