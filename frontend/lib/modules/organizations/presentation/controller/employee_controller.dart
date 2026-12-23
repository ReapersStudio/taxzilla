import 'package:extension_kit/extension_kit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_datagrid/datagrid.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/jobs_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/department.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/employee.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/employees/employees_usecase.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/permission_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/deactivate_employee_dialog.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/employee_profile_dialog.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employee_detail/widgets/reset_password_dialog.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/job_header_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class EmployeeController extends GetxController
    with GetTickerProviderStateMixin {
  final EmployeesUsecase _employeesUseCase;
  final UsersUsecase _usersUseCase;
  final JobsUsecase _jobsUsecase;
  final DashboardController _dashboardController;
  final PermissionController _permissionController;

  late final TabController tabController;
  RxInt selectedTab = 0.obs;

  RxString id = ''.obs;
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
  RxBool isUpdatingEmployee = false.obs;
  RxBool isUpdatingProfile = false.obs;
  RxBool isPrimary = false.obs;
  RxBool isWhatsApp = false.obs;
  RxBool isEdit = false.obs;
  RxBool isEditBasic = false.obs;
  RxBool isEditContact = false.obs;
  RxBool isFetchingEmployee = false.obs;

  Rx<TextFieldState> migrateToState = TextFieldState().obs;
  Rx<TextFieldState> resetPasswordState = TextFieldState().obs;
  Rx<FilterUserData>? selectedMigrateTo;
  RxBool isActivatingEmployee = false.obs;
  RxBool isDeactivatingEmployee = false.obs;
  RxBool isResettingPassword = false.obs;

  Rx<Employee>? employee;

  Rx<Branch>? selectedBranch;
  Rx<Department>? selectedDepartment;
  Rx<Designation>? selectedDesignation;
  Rx<DateTime>? selectedJoinedDate;
  Rx<int> rowIndex = 0.obs;
  Rx<PlatformFile>? selectedFile;

  RxBool isProfileHovered = false.obs;

  RxBool isUpdatingUserDetails = false.obs;

  RxBool isApplyingPermissions = false.obs;

  List<Job> jobs = [];
  RxBool isFetchingJobs = false.obs;

  final Map<String, double> columnWidths = {
    JobHeaderType.jobNo.id: 160,
    JobHeaderType.dueDate.id: 160,
    JobHeaderType.createdAt.id: 160,
    JobHeaderType.agent.id: 160,
    JobHeaderType.client.id: 180,
    JobHeaderType.vertical.id: 160,
    JobHeaderType.service.id: 220,
    JobHeaderType.cro.id: 160,
    JobHeaderType.pro.id: 160,
    JobHeaderType.status.id: 180,
    JobHeaderType.paymentStatus.id: 160,
    JobHeaderType.documentStatus.id: 160,
    JobHeaderType.cancelInfo.id: 200,
    JobHeaderType.isCancelled.id: 160,
    JobHeaderType.cancelReason.id: 220,
    JobHeaderType.canRecur.id: 160,
  };
  RxBool isUpdatingColumnWidth = false.obs;

  EmployeeController(
    this._employeesUseCase,
    this._dashboardController,
    this._jobsUsecase,
    this._usersUseCase,
    this._permissionController,
  );

  @override
  void onInit() {
    super.onInit();
    countryCodeState.value.controller.text = '91';

    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    getEmployeeDetails();

    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      selectedTab.value = tabController.index;
    });
  }

  void onChangeTab(bool isSelected, int tab) {
    tabController.index = tab;
  }

  void getEmployeeDetails() {
    getEmployeeDetailsById(id.value, isInitialFetch: true);
    getJobsOfEmployee();
    _permissionController.getPermissions(id.value);
  }

  void getJobsOfEmployee() async {
    if (isFetchingJobs.value) return;

    isFetchingJobs.value = true;

    final response = await _jobsUsecase.getJobs(assignedTo: id.value);

    jobs = response.data?.items ?? [];
    isFetchingJobs.value = false;
  }

  Future<void> getEmployeeDetailsById(String id,
      {bool isInitialFetch = false}) async {
    if (id.isEmpty) return;
    if (isFetchingEmployee.value) return;

    if (isInitialFetch) isFetchingEmployee(true);

    final DataResponse<Employee> response =
        await _employeesUseCase.getEmployeeDetailsById(id);

    if (response.status.isNotSuccess) {
      isFetchingEmployee(false);
      return Get.context
          ?.showError('Get Employee', message: response.message ?? '');
    }
    storeEmployeeData(response.data);
    setEmployee();
    isFetchingEmployee(false);
  }

  void storeEmployeeData(Employee? data) {
    if (data == null) {
      return employee = null;
    }

    if (employee != null) {
      employee!.value = data;
      return;
    }
    employee = data.obs;
  }

  void onResetPassword() async {
    if (employee == null) return;

    Get.dialog(const ResetPasswordDialog());
  }

  void resetPassword() async {
    if (isResettingPassword.value) return;

    if (employee == null) {
      Get.context?.showError('Employee data is null.');
      return;
    }

    if (!_isResetPasswordValid) return;
    resetPasswordState.clearError();

    isResettingPassword.value = true;

    final DataResponse response = await _usersUseCase.resetPassword(
      id: employee!.value.id,
      password: resetPasswordState.trimmed,
    );

    if (Get.isDialogOpen == true) Get.back();

    handleResponse(response);
  }

  bool get _isResetPasswordValid {
    if (resetPasswordState.trimmed.isEmpty) {
      resetPasswordState.error(TrConstants.passwordCannotBeEmpty.tr);
      return false;
    }

    if (resetPasswordState.trimmed.length < 8) {
      resetPasswordState.error(TrConstants.minimum8CharError.tr);
      return false;
    }

    if (!resetPasswordState.trimmed.contains(RegExp(r'[A-Z]'))) {
      resetPasswordState.error(TrConstants.oneUpperError.tr);
      return false;
    }

    if (!resetPasswordState.trimmed.contains(RegExp(r'[a-z]'))) {
      resetPasswordState.error(TrConstants.oneLowerError.tr);
      return false;
    }

    if (!resetPasswordState.trimmed.contains(RegExp(r'[0-9]'))) {
      resetPasswordState.error(TrConstants.oneNumberError.tr);
      return false;
    }

    resetPasswordState.clearError();
    return true;
  }

  void onDeactivateEmployee() async {
    if (employee == null) return;

    if (employee!.value.isActive == false) return;

    Get.dialog(const DeactivateEmployeeDialog()).whenComplete(() {
      selectedMigrateTo = null;
      migrateToState.clear();
    });
  }

  void deactivateEmployee() async {
    if (employee == null) return;

    if (selectedMigrateTo == null) {
      migrateToState.error('Please select a user to migrate to.');
      return;
    }
    migrateToState.clearError();

    if (isDeactivatingEmployee.value) return;

    isDeactivatingEmployee.value = true;

    final DataResponse response = await _employeesUseCase.deactivateEmployee(
        id: employee!.value.id, migrateTo: selectedMigrateTo!.value.id);

    if (Get.isDialogOpen == true) Get.back();

    handleResponse(response);
  }

  void onSelectMigrateTo(FilterUserData? data) {
    if (data == null) return;

    if (data.id == employee!.value.id) {
      selectedMigrateTo = null;
      migrateToState.error('You cannot migrate to same user.');
      return;
    }
    migrateToState.clearError();

    migrateToState.value.controller.text = data.name;
    if (selectedMigrateTo == null) {
      selectedMigrateTo = data.obs;
      return;
    }
    selectedMigrateTo!.value = data;
  }

  void onActivateEmployee() async {
    if (employee == null) return;

    if (isActivatingEmployee.value) return;

    isActivatingEmployee.value = true;

    final DataResponse response =
        await _employeesUseCase.activateEmployee(employee!.value.id);

    handleResponse(response);
  }

  bool get _isUpdateEmployeeFormValid =>
      _isBranchValid &&
      _isDepartmentValid &&
      _isDesignationValid &&
      _isJoinedOnValid &&
      _isEmployeeIdValid;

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
    isFetchingEmployee.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingEmployee.value = false;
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
    if (branchState.text.isEmpty) {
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
    if (departmentState.text.isEmpty) {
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
    if (designationState.text.isEmpty) {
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

  Future<void> updateEmployee() async {
    if (isUpdatingEmployee.value || !_isUpdateEmployeeFormValid) return;

    isUpdatingEmployee.value = true;

    final DataResponse response = await _employeesUseCase.updateEmployee(
      id: id.value,
      branch: selectedBranch!.value.id,
      department: selectedDepartment!.value.id,
      designation: selectedDesignation!.value.id,
      joinedOn: selectedJoinedDate!.value,
      employeeId: employeeIdState.text,
    );

    if (response.status.isNotSuccess) {
      isUpdatingEmployee.value = false;
      setEmployee();
      return Get.context?.showError(TrConstants.updateEmployee.tr,
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    isEdit.value = false;
    getEmployeeDetailsById(id.value);
    isUpdatingEmployee.value = false;
  }

  void setEmployee() {
    if (employee == null) return;
    nameState.value.controller.text =
        employee!.value.user?.name?.fullName ?? '';
    emailState.value.controller.text = employee!.value.user?.email ?? '';
    countryCodeState.value.controller.text =
        employee!.value.user?.contactNumber?.countryCode?.toString() ?? '91';
    mobileNumberState.value.controller.text =
        employee!.value.user?.contactNumber?.number?.toString() ?? '';
    onBranchChange(employee!.value.branch);
    onDepartmentChange(employee!.value.department);
    onDesignationChange(employee!.value.designation);
    employeeIdState.value.controller.text = employee!.value.employeeId ?? '';
    genderState.value.controller.text = employee!.value.user?.gender ?? '';
    isWhatsApp.value = employee!.value.user?.contactNumber?.isWhatsApp ?? false;
    isPrimary.value = employee!.value.user?.contactNumber?.isPrimary ?? false;
    selectJoinedDate(employee!.value.joinedOn);
  }

  void editBasic() {
    isEditBasic.toggle();

    if (!isEditBasic.value) return setEmployee();
    if (isEditBasic.value) {
      isEdit.value = false;
      isEditContact.value = false;
    }
  }

  void editContact() {
    isEditContact.toggle();
    if (!isEditContact.value) return setEmployee();
    if (isEditContact.value) {
      isEdit.value = false;
      isEditBasic.value = false;
    }
  }

  void editEmployee() {
    isEdit.toggle();
    if (!isEdit.value) return setEmployee();
    if (isEdit.value) {
      isEditContact.value = false;
      isEditBasic.value = false;
    }
  }

  void updateEmployeeProfilePicture() async {
    if (isUpdatingProfile.value) return;
    if (selectedFile == null) return;

    isUpdatingProfile.value = true;

    CustomFileType? fileType = selectedFile!.value.extension.toCustomFileType();

    if (fileType == null) {
      isUpdatingProfile.value = false;

      /// Alert box close.
      Get.back();
      return Get.context?.showError('Invalid file type');
    }

    final DataResponse response = await _usersUseCase.updateProfilePicture(
      fileName: selectedFile!.value.name,
      file: selectedFile!.value.bytes!,
      fileType: fileType,
      id: id.value,
    );

    /// Alert box close.
    if (Get.isDialogOpen == true) Get.back();

    if (response.status.isNotSuccess) {
      isUpdatingProfile.value = false;
      return Get.context?.showError(TrConstants.updateProfilePicture.tr,
          message: response.message ?? '');
    }
    getEmployeeDetailsById(id.value);
    isUpdatingProfile.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  Future<void> pickProfileImage() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true,
      );

      if (result == null) return;

      setFile(result.files.single);

      /// 1 Mb = 1000000 bytes.
      result.files.single.size > 1000000
          ? Get.context?.showError(
              TrConstants.updateProfilePicture.tr,
              message: TrConstants.imageSizeShouldBeLessThenOneMb.tr,
            )
          : Get.dialog(const EmployeeProfileDialog()).whenComplete(() {
              isUpdatingProfile.value = false;
            });
    } on PlatformException catch (e) {
      Get.context?.showError(TrConstants.updateProfilePicture.tr,
          message: '${TrConstants.unsupportedOpertation.tr} ${e.toString}');
    } catch (e) {
      Get.context?.showError(TrConstants.updateProfilePicture.tr,
          message: e.toString());
    }
  }

  void setFile(PlatformFile? file) {
    if (file == null) return;

    if (selectedFile == null) {
      selectedFile = file.obs;
      return;
    }

    selectedFile!.value = file;
  }

  void onHoveredProfilePicture(bool value) {
    isProfileHovered.value = value;
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  bool get _isEmployeeBasicDetailValid => _isNameValid && _isGenderValid;

  bool get _isEmployeeContactDetailValid =>
      _isEmailValid && _isCountryCodeValid && _isPhoneNumberValid;

  void updateEmployeeBasicDetails() async {
    if (employee == null || !_isEmployeeBasicDetailValid) return;

    if (isUpdatingUserDetails.value) return;

    isUpdatingUserDetails.value = true;

    final DataResponse response = await _usersUseCase.updateUserBasicDetails(
      id: employee!.value.id,
      gender: genderState.text,
      first: nameState.trimmed,
    );

    handleResponse(response);
  }

  void updateEmployeeContactInfo() async {
    if (employee == null || !_isEmployeeContactDetailValid) return;

    if (isUpdatingUserDetails.value) return;

    isUpdatingUserDetails.value = true;

    final DataResponse response = await _usersUseCase.updateUserContactInfo(
      id: employee!.value.id,
      email: emailState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: isPrimary.value,
      isWhatsApp: isWhatsApp.value,
    );

    handleResponse(response);
  }

  void applyDesignationPermissions() async {
    if (isApplyingPermissions.value) return;

    if (employee?.value.designation == null) {
      return Get.context?.showError('This Employee don\'t have a Designation.');
    }

    isApplyingPermissions.value = true;

    final response = await _employeesUseCase.applyDesignation(
        employee!.value.id, employee!.value.designation!.id);

    if (response.status.isNotSuccess) {
      isApplyingPermissions.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    isApplyingPermissions.value = false;
    _permissionController.getPermissions(employee!.value.id);
    return Get.context?.showSuccess(response.message ?? '');
  }

  void handleResponse(DataResponse response, {String? title}) {
    isUpdatingEmployee(false);
    isUpdatingUserDetails.value = false;
    isActivatingEmployee.value = false;
    isDeactivatingEmployee.value = false;
    isResettingPassword.value = false;

    if (response.status.isNotSuccess) {
      return Get.context?.showError(response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    getEmployeeDetailsById(employee!.value.id);
    isEdit.value = false;
    isEditBasic.value = false;
    isEditContact.value = false;
  }

  void openJobDetails(index) {
    String id = jobs[index].id;

    Get.toNamed(
      '${AppRoutes.onGoingJobs}/$id',
      id: _dashboardController.id,
    );
  }

  bool onColumnResizeUpdate(ColumnResizeUpdateDetails details) {
    if (details.width < AppSizes.tableColumnMinWidth) return false;

    isUpdatingColumnWidth.value = true;
    columnWidths[details.column.columnName] = details.width;

    isUpdatingColumnWidth.value = false;

    return true;
  }

  @override
  void dispose() {
    Get.reset();
    super.dispose();
  }
}
