import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart' hide FilterType;
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/employees/employees_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/enum/rows_per_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/extension_for_table.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';
import 'package:taxzilla_app/shared/presentation/widgets/existing_users_dialog.dart';

class EmployeesController extends GetxController {
  final EmployeesUsecase _employeesUsecase;
  final DashboardController _dashboardController;

  RxList<UserData> employees = <UserData>[].obs;
  RxBool isFetchingEmployees = false.obs;
  RxBool isPermissionDenied = false.obs;

  RxInt limit = 10.obs;
  RxInt page = 1.obs;
  RxInt total = 0.obs;
  RxInt totalPage = 1.obs;

  RxInt searchPage = 1.obs;
  RxInt searchTotal = 10.obs;
  RxInt searchTotalPage = 1.obs;

  String getIndexValue(int index) {
    return (index, isSearch.value ? searchPage.value : page.value, limit.value)
        .getCurrentIndex;
  }

  final Rx<TextFieldState> rowsPerPageState = TextFieldState().obs;

  String get currentPage => isSearch.value
      ? (searchPage.value, searchTotal.value, limit.value).getRange
      : (page.value, total.value, limit.value).getRange;

  bool get canGoToPreviousPage => isSearch.value ? searchPage > 1 : page > 1;

  bool get canGoToNextPage => isSearch.value
      ? searchPage < searchTotalPage.value
      : page < totalPage.value;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> passwordState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> branchState = TextFieldState().obs;
  Rx<TextFieldState> departmentState = TextFieldState().obs;
  Rx<TextFieldState> designationState = TextFieldState().obs;
  Rx<TextFieldState> joinedOnState = TextFieldState().obs;
  Rx<TextFieldState> employeeIdState = TextFieldState().obs;
  Rx<TextFieldState> genderState = TextFieldState().obs;
  RxBool isWhatsApp = false.obs;

  RxString selectedBranchName = ''.obs;
  RxString selectedDepartmentName = ''.obs;
  RxString selectedDesignationName = ''.obs;
  Rx<DateTime>? selectedJoinedDate;
  RxBool passwordVisible = false.obs;

  RxBool isCreatingEmployee = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  Rx<Branch>? selectedBranch;
  Rx<Department>? selectedDepartment;
  Rx<Designation>? selectedDesignation;
  PopoverController popoverController = PopoverController();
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

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  RxBool isFilterActive = true.obs;
  RxList<Branch> branchesFilteredData = <Branch>[].obs;
  Rx<TextFieldState> branchesFilterState = TextFieldState().obs;
  RxList<Department> departmentsFilteredData = <Department>[].obs;
  Rx<TextFieldState> departmentsFilterState = TextFieldState().obs;
  RxList<Designation> designationsFilteredData = <Designation>[].obs;
  Rx<TextFieldState> designationsFilterState = TextFieldState().obs;
  RxList<Country> countriesFilteredData = <Country>[].obs;
  Rx<TextFieldState> countriesFilterState = TextFieldState().obs;
  RxList<State> statesFilteredData = <State>[].obs;
  Rx<TextFieldState> statesFilterState = TextFieldState().obs;
  RxList<District> districtsFilteredData = <District>[].obs;
  Rx<TextFieldState> districtsFilterState = TextFieldState().obs;

  RxList<UserData> searchedEmployees = <UserData>[].obs;
  Rx<TextFieldState> searchState = TextFieldState().obs;
  RxBool isSearch = false.obs;
  RxBool showCancelSearch = true.obs;
  RxBool isSearchExpanded = false.obs;

  List<UserData> get employeesData =>
      isSearch.value ? searchedEmployees : employees;

  final Map<String, double> columnWidths = {
    'sno': 64,
    'profile': double.nan,
    'email': double.nan,
    'number': double.nan,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  EmployeesController(
    this._employeesUsecase,
    this._dashboardController,
  );

  @override
  void onInit() {
    super.onInit();
    countryCodeState.value.controller.text = '91';

    getEmployees();
  }

  void getEmployees() async {
    if (isFetchingEmployees.value) return;
    isFetchingEmployees.value = true;

    final DataResponse<UsersData> response =
        await _employeesUsecase.getEmployees(
      isActive: statusType,
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      branches: branchesFilteredData.map((e) => e.id).toList(),
      departments: departmentsFilteredData.map((e) => e.id).toList(),
      designations: designationsFilteredData.map((e) => e.id).toList(),
      countries: countriesFilteredData.map((e) => e.name ?? '').toList(),
      states: statesFilteredData.map((e) => e.name ?? '').toList(),
      districts: districtsFilteredData.map((e) => e.name ?? '').toList(),
      name:
          !isSearch.value || searchState.text.isEmpty ? null : searchState.text,
      limit: limit.value,
      page: isSearch.value ? searchPage.value : page.value,
    );

    if (response.status.isNotSuccess) {
      isFetchingEmployees.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context
          ?.showError('Employees', message: response.message ?? 'Try again');
    }

    isFetchingEmployees.value = false;
    if (isSearch.value) {
      return setSearchedEmployees(response.data);
    }

    setEmployees(response.data);
  }

  void setEmployees(UsersData? data) {
    if (data == null) return;

    employees.value = data.items ?? [];
    page.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    total.value = data.total ?? 0;
    totalPage.value = data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void setSearchedEmployees(UsersData? data) {
    if (data == null) return;

    searchedEmployees.value = data.items ?? [];
    searchTotal.value = data.total ?? 0;
    searchPage.value = data.items.isNotNullOrEmpty() ? data.page ?? 1 : 1;
    searchTotalPage.value =
        data.items.isNotNullOrEmpty() ? getPages(data.total) : 1;
  }

  void searchEmployees() {
    if (searchState.text.isEmpty) return;

    isSearch.value = true;
    return getEmployees();
  }

  void clearSearch() {
    isSearch.value = false;
    isSearchExpanded.value = false;
    searchState.clear();
    searchedEmployees.value = [];
    searchPage.value = 1;
    searchTotalPage.value = 1;
  }

  void onSearchChanged(String value) {
    showCancelSearch.value = value.isEmpty;

    if (value.isNotEmpty) searchEmployees();
  }

  void onExpand() {
    isSearchExpanded.toggle();

    if (!isSearchExpanded.value) {
      clearSearch();
    }
  }

  void updatePasswordVisible() {
    passwordVisible.value = !passwordVisible.value;
  }

  void onPasswordChange(String password) => _isPasswordValid;

  bool get _isFormValid =>
      !isCreatingEmployee.value &&
      _isNameValid &&
      _isEmailValid &&
      _isPasswordValid &&
      _isCountryCodeValid &&
      _isPhoneNumberValid &&
      _isBranchValid &&
      _isDepartmentValid &&
      _isDesignationValid &&
      _isJoinedOnValid &&
      _isEmployeeIdValid &&
      _isGenderValid;

  bool get _isNameValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();
    return true;
  }

  bool get _isEmailValid {
    if (emailState.text.isEmpty) {
      emailState.error(TrConstants.emailCannotBeEmpty.tr);
      return false;
    }

    if (!emailState.text.isEmail) {
      emailState.error(TrConstants.notValidEmail.tr);
      return false;
    }

    emailState.clearError();
    return true;
  }

  bool get _isPasswordValid {
    if (passwordState.text.isEmpty) {
      passwordState.error(TrConstants.passwordCannotBeEmpty.tr);
      return false;
    }

    if (passwordState.value.controller.text.length < 8) {
      passwordState.error(TrConstants.minimum8CharError.tr);
      return false;
    }

    if (!passwordState.text.contains(RegExp(r'[A-Z]'))) {
      passwordState.error(TrConstants.oneUpperError.tr);
      return false;
    }

    if (!passwordState.text.contains(RegExp(r'[a-z]'))) {
      passwordState.error(TrConstants.oneLowerError.tr);
      return false;
    }

    if (!passwordState.text.contains(RegExp(r'[0-9]'))) {
      passwordState.error(TrConstants.oneNumberError.tr);
      return false;
    }

    passwordState.clearError();
    return true;
  }

  bool get _isPhoneNumberValid {
    if (mobileNumberState.text.isEmpty) {
      mobileNumberState.error(TrConstants.phoneNumberCannotBeEmpty.tr);
      return false;
    }

    if (mobileNumberState.text.length < AppConstants.minPhoneNumberLength) {
      mobileNumberState.error(TrConstants.phoneNumberMustBe.tr);
      return false;
    }

    mobileNumberState.clearError();
    return true;
  }

  bool get _isJoinedOnValid {
    if (joinedOnState.text.isEmpty) {
      joinedOnState.error(TrConstants.joinedOnCannotBeEmpty.tr);
      return false;
    }

    joinedOnState.clearError();
    return true;
  }

  void onCountryCodeChange(String? code) {
    isFetchingEmployees.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingEmployees.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  void onBranchChange(Branch? branch) {
    if (branch == null) return;

    branchState.value.controller.text = branch.name ?? '';

    if (selectedBranch != null) {
      selectedBranch!(branch);
      return;
    }

    selectedBranch = branch.obs;
  }

  bool get _isBranchValid {
    if (selectedBranch == null) {
      branchState.error(TrConstants.branchNameCannotBeEmpty.tr);
      return false;
    }

    branchState.clearError();
    return true;
  }

  void onDepartmentChange(Department? department) {
    if (department == null) return;

    departmentState.value.controller.text = department.name ?? '';

    if (selectedDepartment == null) {
      selectedDepartment = department.obs;
      return;
    }

    selectedDepartment!.value = department;
  }

  bool get _isDepartmentValid {
    if (selectedDepartment == null) {
      departmentState.error(TrConstants.departmentNameCannotBeEmpty.tr);
      return false;
    }

    departmentState.clearError();
    return true;
  }

  void onDesignationChange(Designation? designation) {
    if (designation == null) return;

    designationState.value.controller.text = designation.name ?? '';

    if (selectedDesignation == null) {
      selectedDesignation = designation.obs;
      return;
    }

    selectedDesignation!.value = designation;
  }

  bool get _isDesignationValid {
    if (selectedDesignation == null) {
      designationState.error(TrConstants.designationCannotBeEmpty.tr);
      return false;
    }

    designationState.clearError();
    return true;
  }

  void onGenderChange(String? name) {
    if (name == null) return;

    genderState.value.controller.text = name;
  }

  bool get _isGenderValid {
    if (genderState.text.isEmpty) {
      genderState.error(TrConstants.genderCannotBeEmpty.tr);
      return false;
    }

    genderState.clearError();
    return true;
  }

  bool get _isEmployeeIdValid {
    if (employeeIdState.text.isEmpty) {
      employeeIdState.error(TrConstants.employeeIdCannotBeEmpty.tr);
      return false;
    }
    employeeIdState.clearError();
    return true;
  }

  void selectJoinedDate(DateTime? date) {
    if (date == null) return;

    joinedOnState.value.controller.text = date.toDDMMYYYY;

    if (selectedJoinedDate == null) {
      selectedJoinedDate = date.obs;
      return;
    }

    selectedJoinedDate!(date);
  }

  void createEmployee() async {
    if (!_isFormValid) return;

    isCreatingEmployee.value = true;

    final DataResponse response = await _employeesUsecase.createEmployee(
      firstName: nameState.trimmed,
      workEmail: emailState.text,
      password: passwordState.text,
      countryCode: int.tryParse(countryCodeState.trimmed) ?? 0,
      mobileNumber: int.tryParse(mobileNumberState.trimmed) ?? 0,
      isPrimary: true,
      isWhatsApp: isWhatsApp.value,
      branch: selectedBranch!.value.id,
      department: selectedDepartment!.value.id,
      designation: selectedDesignation!.value.id,
      joinedOn: selectedJoinedDate!.value,
      employeeId: employeeIdState.trimmed,
      gender: genderState.trimmed,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      if (response.status.isConflict) {
        if (response.data is List) {
          final data =
              (response.data as List).map((e) => User.fromJson(e)).toList();

          closeEndDrawer();
          Get.dialog(ExistingUsersDialog(
            error: response.message,
            users: data,
            onClose: closeDialog,
          ));
          return;
        }
      }

      isCreatingEmployee(false);
      isActivatingOrDeactivating(false);
      return Get.context?.showError(title ?? (TrConstants.createEmployee.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    closeEndDrawer();
    clear();
    getEmployees();
  }

  UserData? getEmployeeFromId(String id) {
    if (employees.any((e) => e.id == id)) {
      return employees.firstWhereOrNull((e) => e.id == id);
    }

    return null;
  }

  void closeDialog() {
    Get.back();
    clear();
  }

  void openEndDrawer() {
    if (Get.context != null && Get.context!.isMobile) {
      Get.toNamed(AppRoutes.newEmployee, id: _dashboardController.id);
      return;
    }

    if (scaffoldKey.currentState?.isEndDrawerOpen != true) {
      scaffoldKey.currentState?.openEndDrawer();
    }
  }

  void closeEndDrawer() {
    if (scaffoldKey.currentState?.isEndDrawerOpen == true) {
      scaffoldKey.currentState?.closeEndDrawer();
    }
  }

  void pickDate() async {
    if (Get.context == null) return;
    DateTime? pickedDate = await showDatePicker(
      context: Get.context!,
      lastDate: DateTime.now(),
      firstDate: AppConstants.firstDate,
      initialDate: selectedJoinedDate?.value ?? DateTime.now(),
    );

    selectJoinedDate(pickedDate);
  }

  void clear() {
    countryCodeState.value.controller.text = '91';
    nameState.clear();
    emailState.clear();
    passwordState.clear();
    mobileNumberState.clear();
    branchState.clear();
    designationState.clear();
    departmentState.clear();
    joinedOnState.clear();
    employeeIdState.clear();
    genderState.clear();
    isWhatsApp(false);
    isCreatingEmployee(false);
    isActivatingOrDeactivating(false);
    selectedJoinedDate = null;
    selectedBranch = null;
    selectedDepartment = null;
    selectedDesignation = null;
  }

  void onChangeBranches(Branch? data) {
    if (data == null) return;

    if (branchesFilteredData.any((e) => e.id == data.id)) {
      branchesFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      branchesFilteredData.add(data);
    }

    branchesFilterState.clear();
  }

  void onChangeDepartments(Department? data) {
    if (data == null) return;

    if (departmentsFilteredData.any((e) => e.id == data.id)) {
      departmentsFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      departmentsFilteredData.add(data);
    }

    departmentsFilterState.clear();
  }

  void onChangeDesignations(Designation? data) {
    if (data == null) return;

    if (designationsFilteredData.any((e) => e.id == data.id)) {
      designationsFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      designationsFilteredData.add(data);
    }

    designationsFilterState.clear();
  }

  void onChangeCountries(Country? data) {
    if (data == null) return;

    if (countriesFilteredData.any((e) => e.id == data.id)) {
      countriesFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      countriesFilteredData.add(data);
    }

    countriesFilterState.clear();
  }

  void onChangeStates(State? data) {
    if (data == null) return;

    if (statesFilteredData.any((e) => e.id == data.id)) {
      statesFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      statesFilteredData.add(data);
    }

    statesFilterState.clear();
  }

  void onChangeDistricts(District? data) {
    if (data == null) return;

    if (districtsFilteredData.any((e) => e.id == data.id)) {
      districtsFilteredData.removeWhere((e) => e.id == data.id);
    } else {
      districtsFilteredData.add(data);
    }

    districtsFilterState.clear();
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

  void openEmployee(int index) {
    String id =
        isSearch.value ? searchedEmployees[index].id : employees[index].id;

    Get.toNamed(
      '${AppRoutes.employees}/$id',
      id: _dashboardController.id,
    );
  }

  void onFilter() {
    page.value = 1;
    searchPage.value = 1;

    onPopOverClose();
    getEmployees();
  }

  void onFilterClear() {
    if (designationsFilteredData.isNotEmpty ||
        branchesFilteredData.isNotEmpty ||
        departmentsFilteredData.isNotEmpty ||
        selectedStatusType.value != FilterType.any ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      designationsFilteredData.clear();
      branchesFilteredData.clear();
      departmentsFilteredData.clear();
      selectedStatusType.value = FilterType.active;
      selectedSortByType.value = SortBy.nameBy;
      isAscending.value = true;
      searchState.clear();
      isSearch.value = false;
      searchedEmployees.value = [];

      return onFilter();
    }
    onPopOverClose();
  }

  void onPopOverClose() {
    popoverController.close();
  }

  int getPages(int? length) {
    return length == null ? 1 : (length / limit.value).ceilToDouble().toInt();
  }

  void changePage(int value) {
    if (isSearch.value) {
      searchPage.value = value;
      getEmployees();
      return;
    }

    page.value = value;
    getEmployees();
  }

  void previousPage() {
    changePage(isSearch.value ? searchPage.value - 1 : page.value - 1);
  }

  void nextPage() {
    changePage(isSearch.value ? searchPage.value + 1 : page.value + 1);
  }

  void firstPage() {
    changePage(1);
  }

  void lastPage() {
    changePage(isSearch.value ? searchTotalPage.value : totalPage.value);
  }

  void changedLimit(String? value) {
    RowsPerPage? rows = value.toRowsPerPage();
    if (rows == null) return;

    limit.value = rows.value;
    page.value = 1;
    searchPage.value = 1;
    getEmployees();
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }
}
