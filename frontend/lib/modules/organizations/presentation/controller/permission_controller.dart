import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/permission_submodules.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/designations/designations_usecase.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/permissions.dart';
import 'package:taxzilla_app/modules/permission/domain/usecases/permissions_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class PermissionController extends GetxController {
  final PermissionsUsecase _permissionsUsecase;
  final AuthUsecase _authUsecase;
  final DesignationsUsecase _designationsUsecase;
  final EventService _eventService;

  Rx<String> currentUserId = ''.obs;
  Rx<String> employeeId = ''.obs;
  Rx<Permissions>? permissions;
  RxBool isFetchingPermissions = false.obs;

  RxBool isEditPermissions = false.obs;
  RxBool isUpdatingPermission = false.obs;

  /// Organization Permissions
  ///
  /// Branch Permissions
  RxBool branchAccess = false.obs;
  RxBool createBranch = false.obs;
  RxBool viewBranches = false.obs;
  RxBool editBranch = false.obs;
  RxBool deactivateBranch = false.obs;
  RxBool activateBranch = false.obs;

  /// Department Permissions
  RxBool departmentAccess = false.obs;
  RxBool createDepartment = false.obs;
  RxBool viewDepartments = false.obs;
  RxBool editDepartment = false.obs;
  RxBool deactivateDepartment = false.obs;
  RxBool activateDepartment = false.obs;

  /// Designation Permissions
  RxBool designationAccess = false.obs;
  RxBool createDesignation = false.obs;
  RxBool viewDesignations = false.obs;
  RxBool editDesignations = false.obs;
  RxBool deactivateDesignation = false.obs;
  RxBool activateDesignation = false.obs;

  /// Employee Permissions
  RxBool employeeAccess = false.obs;
  RxBool createEmployee = false.obs;
  RxBool viewEmployees = false.obs;
  RxBool editEmployee = false.obs;
  RxBool deactivateEmployee = false.obs;
  RxBool activateEmployee = false.obs;
  RxBool viewEmployeePermissions = false.obs;
  RxBool editEmployeePermissions = false.obs;

  /// Config Permissions
  RxBool configsAccess = false.obs;
  RxBool editQuoteOfTheDay = false.obs;
  RxBool editPrefixes = false.obs;
  RxBool editRoles = false.obs;
  RxBool manageTaskStatus = false.obs;

  /// Migration Permission
  RxBool migrationAccess = false.obs;

  ////

  /// Services Permissions
  ///
  /// Service Permissions
  RxBool serviceAccess = false.obs;
  RxBool createService = false.obs;
  RxBool viewServices = false.obs;
  RxBool editService = false.obs;
  RxBool deactivateService = false.obs;
  RxBool activateService = false.obs;
  RxBool approveService = false.obs;

  /// Vertical Permission
  RxBool verticalAccess = false.obs;
  RxBool createVertical = false.obs;
  RxBool viewVerticals = false.obs;
  RxBool editVertical = false.obs;
  RxBool deactivateVertical = false.obs;
  RxBool activateVertical = false.obs;

  //// Clients Permission
  ///
  /// Client Permission
  RxBool clientAccess = false.obs;
  RxBool createClient = false.obs;
  RxBool viewClients = false.obs;
  RxBool editClient = false.obs;
  RxBool deactivateClient = false.obs;
  RxBool activateClient = false.obs;

  /// Account Permission
  RxBool accountAccess = false.obs;
  RxBool createAccount = false.obs;
  RxBool viewAccounts = false.obs;
  RxBool editAccount = false.obs;
  RxBool deactivateAccount = false.obs;
  RxBool activateAccount = false.obs;

  /// Document Permission
  RxBool documentAccess = false.obs;
  RxBool createDocument = false.obs;
  RxBool viewDocuments = false.obs;
  RxBool editDocument = false.obs;
  RxBool deactivateDocument = false.obs;
  RxBool activateDocument = false.obs;

  /// External Permission
  ///
  /// Agent Permission
  RxBool agentAccess = false.obs;
  RxBool createAgent = false.obs;
  RxBool viewAgents = false.obs;
  RxBool editAgent = false.obs;
  RxBool deactivateAgent = false.obs;
  RxBool activateAgent = false.obs;

  /// Vendor Permission
  RxBool vendorAccess = false.obs;
  RxBool createVendor = false.obs;
  RxBool viewVendors = false.obs;
  RxBool editVendor = false.obs;
  RxBool deactivateVendor = false.obs;
  RxBool activateVendor = false.obs;

  /// Options Permission
  ///
  /// Country Permission
  RxBool countryAccess = false.obs;
  RxBool createCountry = false.obs;
  RxBool viewCountries = false.obs;
  RxBool editCountry = false.obs;
  RxBool deactivateCountry = false.obs;
  RxBool activateCountry = false.obs;

  /// DocType Permission
  RxBool docTypeAccess = false.obs;
  RxBool createDocType = false.obs;
  RxBool viewDocTypes = false.obs;
  RxBool editDocType = false.obs;
  RxBool deactivateDocType = false.obs;
  RxBool activateDocType = false.obs;

  /// District Permission
  RxBool districtAccess = false.obs;
  RxBool createDistrict = false.obs;
  RxBool viewDistricts = false.obs;
  RxBool editDistrict = false.obs;
  RxBool deactivateDistrict = false.obs;
  RxBool activateDistrict = false.obs;

  ///  State Permission
  RxBool stateAccess = false.obs;
  RxBool createState = false.obs;
  RxBool viewStates = false.obs;
  RxBool editState = false.obs;
  RxBool deactivateState = false.obs;
  RxBool activateState = false.obs;

  /// Industry Permission
  RxBool industryAccess = false.obs;
  RxBool createIndustry = false.obs;
  RxBool viewIndustries = false.obs;
  RxBool editIndustry = false.obs;
  RxBool deactivateIndustry = false.obs;
  RxBool activateIndustry = false.obs;

  /// SubIndustry Permission
  RxBool subIndustryAccess = false.obs;
  RxBool createSubIndustry = false.obs;
  RxBool viewSubIndustries = false.obs;
  RxBool editSubIndustry = false.obs;
  RxBool deactivateSubIndustry = false.obs;
  RxBool activateSubIndustry = false.obs;

  /// Reason Permission
  RxBool reasonAccess = false.obs;
  RxBool createReason = false.obs;
  RxBool viewReasons = false.obs;
  RxBool editReason = false.obs;
  RxBool deactivateReason = false.obs;
  RxBool activateReason = false.obs;

  /// VendorType Permission
  RxBool vendorTypeAccess = false.obs;
  RxBool createVendorType = false.obs;
  RxBool viewVendorTypes = false.obs;
  RxBool editVendorType = false.obs;
  RxBool deactivateVendorType = false.obs;
  RxBool activateVendorType = false.obs;

  /// PasswordSite Permission
  RxBool passwordSiteAccess = false.obs;
  RxBool createPasswordSite = false.obs;
  RxBool viewPasswordSites = false.obs;
  RxBool editPasswordSite = false.obs;
  RxBool deactivatePasswordSite = false.obs;
  RxBool activatePasswordSite = false.obs;

  /// Sales
  ///
  ///  Enquiry Permission
  RxBool enquiryAccess = false.obs;
  RxBool createEnquiry = false.obs;
  RxBool viewAllEnquiries = false.obs;
  RxBool viewOwnEnquiries = false.obs;
  RxBool editAllEnquiries = false.obs;
  RxBool editOwnEnquiries = false.obs;
  RxBool deactivateEnquiry = false.obs;
  RxBool activateEnquiry = false.obs;
  RxBool assignEmployee = false.obs;

  /// Work
  ///
  ///  Task Permission
  RxBool taskAccess = false.obs;
  RxBool createTask = false.obs;
  RxBool viewAllTasks = false.obs;
  RxBool viewOwnTasks = false.obs;
  RxBool editAllTasks = false.obs;
  RxBool editOwnTasks = false.obs;
  RxBool activateTask = false.obs;
  RxBool deactivateTask = false.obs;

  ///  Job Permission
  RxBool jobAccess = false.obs;
  RxBool createJob = false.obs;
  RxBool viewAllJobs = false.obs;
  RxBool viewOwnJobs = false.obs;
  RxBool editAllJobs = false.obs;
  RxBool editOwnJobs = false.obs;
  RxBool activateJob = false.obs;
  RxBool deactivateJob = false.obs;

  /// Designation Permissions
  Rx<String> designationId = ''.obs;
  RxBool isFromDesignation = false.obs;

  PermissionController(
    this._permissionsUsecase,
    this._designationsUsecase,
    this._eventService,
    this._authUsecase,
  ) {
    getCurrentUserId();
  }

  void getCurrentUserId() async {
    final response = await _authUsecase.getUserId();

    currentUserId.value = response.data ?? '';
  }

  void editPermissions() {
    isEditPermissions.toggle();
  }

  Future<Permissions?> getPermissions(String id,
      {bool isEmployeePermission = true}) async {
    if (isFetchingPermissions.value) return null;

    if (isEmployeePermission) isFetchingPermissions.value = true;

    employeeId.value = id;

    final DataResponse<Permissions> response =
        await _permissionsUsecase.getPermissions(id);

    if (response.status.isNotSuccess) {
      isFetchingPermissions.value = false;

      Get.context?.showError(response.message);
      return null;
    }

    isFetchingPermissions.value = false;
    isFromDesignation.value = false;
    if (isEmployeePermission) setPermission(response.data);

    return response.data;
  }

  void setDesignationPermissions(Permissions? data, String id) {
    isEditPermissions.value = false;
    isFromDesignation.value = true;
    designationId.value = id;
    setPermission(data);
  }

  void setPermission(Permissions? data) {
    if (data == null) return;

    /// Organization Permissions
    ///
    /// Branch Permissions
    editBranch.value = data.organization?.branch?.editBranch ?? false;
    branchAccess.value = data.organization?.branch?.access ?? false;
    createBranch.value = data.organization?.branch?.createBranch ?? false;
    viewBranches.value = data.organization?.branch?.viewBranches ?? false;
    activateBranch.value = data.organization?.branch?.activateBranch ?? false;
    deactivateBranch.value =
        data.organization?.branch?.deactivateBranch ?? false;

    /// Department Permissions
    editDepartment.value =
        data.organization?.department?.editDepartment ?? false;
    viewDepartments.value =
        data.organization?.department?.viewDepartments ?? false;
    departmentAccess.value = data.organization?.department?.access ?? false;
    createDepartment.value =
        data.organization?.department?.createDepartment ?? false;
    activateDepartment.value =
        data.organization?.department?.activateDepartment ?? false;
    deactivateDepartment.value =
        data.organization?.department?.deactivateDepartment ?? false;

    /// Designation Permissions
    viewDesignations.value =
        data.organization?.designation?.viewDesignations ?? false;
    editDesignations.value =
        data.organization?.designation?.editDesignations ?? false;
    designationAccess.value = data.organization?.designation?.access ?? false;
    createDesignation.value =
        data.organization?.designation?.createDesignation ?? false;
    activateDesignation.value =
        data.organization?.designation?.activateDesignation ?? false;
    deactivateDesignation.value =
        data.organization?.designation?.deactivateDesignation ?? false;

    /// Employee Permissions
    editEmployee.value = data.organization?.employee?.editEmployee ?? false;
    viewEmployees.value = data.organization?.employee?.viewEmployees ?? false;
    employeeAccess.value = data.organization?.employee?.access ?? false;
    createEmployee.value = data.organization?.employee?.createEmployee ?? false;
    activateEmployee.value =
        data.organization?.employee?.activateEmployee ?? false;
    deactivateEmployee.value =
        data.organization?.employee?.deactivateEmployee ?? false;
    editEmployeePermissions.value =
        data.organization?.employee?.editEmployeePermissions ?? false;
    viewEmployeePermissions.value =
        data.organization?.employee?.viewEmployeePermissions ?? false;

    /// Config Permissions
    configsAccess.value = data.organization?.config?.access ?? false;
    editQuoteOfTheDay.value =
        data.organization?.config?.editQuoteOfTheDay ?? false;
    editPrefixes.value = data.organization?.config?.editPrefixes ?? false;
    editRoles.value = data.organization?.config?.editRoles ?? false;
    manageTaskStatus.value =
        data.organization?.config?.manageTaskStatus ?? false;

    /// Migration Permissions
    migrationAccess.value = data.organization?.migration?.access ?? false;

    /// Services Permissions
    ///
    /// Service Permissions
    editService.value = data.services?.service?.editService ?? false;
    viewServices.value = data.services?.service?.viewServices ?? false;
    serviceAccess.value = data.services?.service?.access ?? false;
    createService.value = data.services?.service?.createService ?? false;
    approveService.value = data.services?.service?.approveService ?? false;
    activateService.value = data.services?.service?.activateService ?? false;
    deactivateService.value =
        data.services?.service?.deactivateService ?? false;

    /// Vertical Permission
    editVertical.value = data.services?.vertical?.editVertical ?? false;
    viewVerticals.value = data.services?.vertical?.viewVerticals ?? false;
    verticalAccess.value = data.services?.vertical?.access ?? false;
    createVertical.value = data.services?.vertical?.createVertical ?? false;
    activateVertical.value = data.services?.vertical?.activateVertical ?? false;
    deactivateVertical.value =
        data.services?.vertical?.deactivateVertical ?? false;

    //// Clients Permission
    ///
    /// Client Permission
    editClient.value = data.clients?.client?.editClient ?? false;
    viewClients.value = data.clients?.client?.viewClients ?? false;
    clientAccess.value = data.clients?.client?.access ?? false;
    createClient.value = data.clients?.client?.createClient ?? false;
    activateClient.value = data.clients?.client?.activateClient ?? false;
    deactivateClient.value = data.clients?.client?.deactivateClient ?? false;

    /// Account Permission
    editAccount.value = data.clients?.account?.editAccount ?? false;
    viewAccounts.value = data.clients?.account?.viewAccounts ?? false;
    accountAccess.value = data.clients?.account?.access ?? false;
    createAccount.value = data.clients?.account?.createAccount ?? false;
    activateAccount.value = data.clients?.account?.activateAccount ?? false;
    deactivateAccount.value = data.clients?.account?.deactivateAccount ?? false;

    /// Document Permission
    editDocument.value = data.clients?.document?.editDocument ?? false;
    viewDocuments.value = data.clients?.document?.viewDocuments ?? false;
    documentAccess.value = data.clients?.document?.access ?? false;
    createDocument.value = data.clients?.document?.createDocument ?? false;
    activateDocument.value = data.clients?.document?.activateDocument ?? false;
    deactivateDocument.value =
        data.clients?.document?.deactivateDocument ?? false;

    /// External Permission
    ///
    /// Agent Permission
    editAgent.value = data.external?.agent?.editAgent ?? false;
    viewAgents.value = data.external?.agent?.viewAgents ?? false;
    agentAccess.value = data.external?.agent?.access ?? false;
    createAgent.value = data.external?.agent?.createAgent ?? false;
    activateAgent.value = data.external?.agent?.activateAgent ?? false;
    deactivateAgent.value = data.external?.agent?.deactivateAgent ?? false;

    /// Vendor Permission
    editVendor.value = data.external?.vendor?.editVendor ?? false;
    viewVendors.value = data.external?.vendor?.viewVendors ?? false;
    vendorAccess.value = data.external?.vendor?.access ?? false;
    createVendor.value = data.external?.vendor?.createVendor ?? false;
    activateVendor.value = data.external?.vendor?.activateVendor ?? false;
    deactivateVendor.value = data.external?.vendor?.deactivateVendor ?? false;

    /// Options Permission
    ///
    /// Country Permission
    editCountry.value = data.options?.country?.editCountry ?? false;
    countryAccess.value = data.options?.country?.access ?? false;
    createCountry.value = data.options?.country?.createCountry ?? false;
    viewCountries.value = data.options?.country?.viewCountries ?? false;
    activateCountry.value = data.options?.country?.activateCountry ?? false;
    deactivateCountry.value = data.options?.country?.deactivateCountry ?? false;

    /// DocType Permission
    editDocType.value = data.options?.docType?.editDocType ?? false;
    viewDocTypes.value = data.options?.docType?.viewDocTypes ?? false;
    docTypeAccess.value = data.options?.docType?.access ?? false;
    createDocType.value = data.options?.docType?.createDocType ?? false;
    activateDocType.value = data.options?.docType?.activateDocType ?? false;
    deactivateDocType.value = data.options?.docType?.deactivateDocType ?? false;

    /// District Permission
    editDistrict.value = data.options?.district?.editDistrict ?? false;
    viewDistricts.value = data.options?.district?.viewDistricts ?? false;
    districtAccess.value = data.options?.district?.access ?? false;
    createDistrict.value = data.options?.district?.createDistrict ?? false;
    activateDistrict.value = data.options?.district?.activateDistrict ?? false;
    deactivateDistrict.value =
        data.options?.district?.deactivateDistrict ?? false;

    ///  State Permission
    editState.value = data.options?.state?.editState ?? false;
    viewStates.value = data.options?.state?.viewStates ?? false;
    stateAccess.value = data.options?.state?.access ?? false;
    createState.value = data.options?.state?.createState ?? false;
    activateState.value = data.options?.state?.activateState ?? false;
    deactivateState.value = data.options?.state?.deactivateState ?? false;

    /// Industry Permission
    editIndustry.value = data.options?.industry?.editIndustry ?? false;
    industryAccess.value = data.options?.industry?.access ?? false;
    createIndustry.value = data.options?.industry?.createIndustry ?? false;
    viewIndustries.value = data.options?.industry?.viewIndustries ?? false;
    activateIndustry.value = data.options?.industry?.activateIndustry ?? false;
    deactivateIndustry.value =
        data.options?.industry?.deactivateIndustry ?? false;

    /// SubIndustry Permission
    editSubIndustry.value = data.options?.subIndustry?.editSubIndustry ?? false;
    subIndustryAccess.value = data.options?.subIndustry?.access ?? false;
    createSubIndustry.value =
        data.options?.subIndustry?.createSubIndustry ?? false;
    viewSubIndustries.value =
        data.options?.subIndustry?.viewSubIndustries ?? false;
    activateSubIndustry.value =
        data.options?.subIndustry?.activateSubIndustry ?? false;
    deactivateSubIndustry.value =
        data.options?.subIndustry?.deactivateSubIndustry ?? false;

    /// Reason Permission
    editReason.value = data.options?.reason?.editReason ?? false;
    reasonAccess.value = data.options?.reason?.access ?? false;
    createReason.value = data.options?.reason?.createReason ?? false;
    viewReasons.value = data.options?.reason?.viewReasons ?? false;
    activateReason.value = data.options?.reason?.activateReason ?? false;
    deactivateReason.value = data.options?.reason?.deactivateReason ?? false;

    /// VendorType Permission
    editVendorType.value = data.options?.vendorType?.editVendorType ?? false;
    vendorTypeAccess.value = data.options?.vendorType?.access ?? false;
    createVendorType.value =
        data.options?.vendorType?.createVendorType ?? false;
    viewVendorTypes.value = data.options?.vendorType?.viewVendorTypes ?? false;
    activateVendorType.value =
        data.options?.vendorType?.activateVendorType ?? false;
    deactivateVendorType.value =
        data.options?.vendorType?.deactivateVendorType ?? false;

    /// PasswordSite Permission
    editPasswordSite.value =
        data.options?.passwordSite?.editPasswordSite ?? false;
    passwordSiteAccess.value = data.options?.passwordSite?.access ?? false;
    createPasswordSite.value =
        data.options?.passwordSite?.createPasswordSite ?? false;
    viewPasswordSites.value =
        data.options?.passwordSite?.viewPasswordSites ?? false;
    activatePasswordSite.value =
        data.options?.passwordSite?.activatePasswordSite ?? false;
    deactivatePasswordSite.value =
        data.options?.passwordSite?.deactivatePasswordSite ?? false;

    /// Sales
    /// Enquiry Permission
    editAllEnquiries.value = data.sales?.enquiry?.editAllEnquiries ?? false;
    editOwnEnquiries.value = data.sales?.enquiry?.editOwnEnquiries ?? false;
    enquiryAccess.value = data.sales?.enquiry?.access ?? false;
    createEnquiry.value = data.sales?.enquiry?.createEnquiry ?? false;
    viewAllEnquiries.value = data.sales?.enquiry?.viewAllEnquiries ?? false;
    viewOwnEnquiries.value = data.sales?.enquiry?.viewOwnEnquiries ?? false;
    activateEnquiry.value = data.sales?.enquiry?.activateEnquiry ?? false;
    deactivateEnquiry.value = data.sales?.enquiry?.deactivateEnquiry ?? false;
    assignEmployee.value = data.sales?.enquiry?.assignEmployee ?? false;

    /// Work
    ///
    ///  Task Permission
    taskAccess.value = data.work?.task?.access ?? false;
    createTask.value = data.work?.task?.createTask ?? false;
    viewAllTasks.value = data.work?.task?.viewAllTasks ?? false;
    viewOwnTasks.value = data.work?.task?.viewOwnTasks ?? false;
    editAllTasks.value = data.work?.task?.editAllTasks ?? false;
    editOwnTasks.value = data.work?.task?.editOwnTasks ?? false;
    activateTask.value = data.work?.task?.activateTask ?? false;
    deactivateTask.value = data.work?.task?.deactivateTask ?? false;

    ///  Job Permission
    jobAccess.value = data.work?.job?.access ?? false;
    createJob.value = data.work?.job?.createJob ?? false;
    viewAllJobs.value = data.work?.job?.viewAllJobs ?? false;
    viewOwnJobs.value = data.work?.job?.viewOwnJobs ?? false;
    editAllJobs.value = data.work?.job?.editAllJobs ?? false;
    editOwnJobs.value = data.work?.job?.editOwnJobs ?? false;
    activateJob.value = data.work?.job?.activateJob ?? false;
    deactivateJob.value = data.work?.job?.deactivateJob ?? false;

    if (permissions == null) {
      permissions = data.obs;
      return;
    }

    permissions!.value = data;
  }

  Future<bool> updatePermission(String? permission, bool isEnabled) async {
    if (isUpdatingPermission.value ||
        (isFromDesignation.value
            ? designationId.isEmpty
            : employeeId.isEmpty) ||
        permission.isNullOrEmpty) {
      return !isEnabled;
    }

    isUpdatingPermission.value = true;
    if (isFromDesignation.value) {
      final response = await _designationsUsecase.updateDesignationPermission(
          id: designationId.value,
          isEnabled: isEnabled,
          permission: permission!);
      return handleResponse(isEnabled, response.status, response.message,
          response.data?.permissions);
    }

    final DataResponse<Permissions> response = await _permissionsUsecase
        .updatePermissions(employeeId.value, permission!, isEnabled);

    return handleResponse(
        isEnabled, response.status, response.message, response.data);
  }

  bool handleResponse(
      bool isEnabled, Status? status, String? message, Permissions? data) {
    if (status.isNotSuccess) {
      isUpdatingPermission.value = false;
      Get.context?.showError(TrConstants.updatePermission.tr,
          message: message ?? 'Update Permission Failed.');
      return !isEnabled;
    }

    isUpdatingPermission.value = false;
    setPermission(data);
    if (employeeId.value == currentUserId.value) {
      _eventService.addEvent(AppEvents.refreshPermissions);
    }

    Get.context?.showSuccess(message ?? 'Permission updated successfully..!');
    return isEnabled;
  }

  /// Branch

  void onBranchAccessChanged(bool? value) async {
    if (value == null) return;

    branchAccess.value =
        await updatePermission(PermissionSubmodule.branch.access, value);
  }

  void onActivateBranchChanged(bool? value) async {
    if (value == null) return;

    activateBranch.value =
        await updatePermission(PermissionSubmodule.branch.activate, value);
  }

  void onCreateBranchChanged(bool? value) async {
    if (value == null) return;

    createBranch.value =
        await updatePermission(PermissionSubmodule.branch.create, value);
  }

  void onDeactivateBranchChanged(bool? value) async {
    if (value == null) return;

    deactivateBranch.value =
        await updatePermission(PermissionSubmodule.branch.deactivate, value);
  }

  void onEditBranchChanged(bool? value) async {
    if (value == null) return;

    editBranch.value =
        await updatePermission(PermissionSubmodule.branch.edit, value);
  }

  void onViewBranchedChanged(bool? value) async {
    if (value == null) return;

    viewBranches.value =
        await updatePermission(PermissionSubmodule.branch.view, value);
  }

  /// Departement

  void onDepartmentAccessChanged(bool? value) async {
    if (value == null) return;

    departmentAccess.value =
        await updatePermission(PermissionSubmodule.department.access, value);
  }

  void onActivateDepartmentChanged(bool? value) async {
    if (value == null) return;

    activateDepartment.value =
        await updatePermission(PermissionSubmodule.department.activate, value);
  }

  void onCreateDepartmentChanged(bool? value) async {
    if (value == null) return;

    createDepartment.value =
        await updatePermission(PermissionSubmodule.department.create, value);
  }

  void onDeactivateDepartmentChanged(bool? value) async {
    if (value == null) return;

    deactivateDepartment.value = await updatePermission(
        PermissionSubmodule.department.deactivate, value);
  }

  void onEditDepartmentChanged(bool? value) async {
    if (value == null) return;

    editDepartment.value =
        await updatePermission(PermissionSubmodule.department.edit, value);
  }

  void onViewDepartmentChanged(bool? value) async {
    if (value == null) return;

    viewDepartments.value =
        await updatePermission(PermissionSubmodule.department.view, value);
  }

  /// Designation

  void onDesignationAccessChanged(bool? value) async {
    if (value == null) return;

    designationAccess.value =
        await updatePermission(PermissionSubmodule.designation.access, value);
  }

  void onActivateDesignationChanged(bool? value) async {
    if (value == null) return;

    activateDesignation.value =
        await updatePermission(PermissionSubmodule.designation.activate, value);
  }

  void onCreateDesignationChanged(bool? value) async {
    if (value == null) return;

    createDesignation.value =
        await updatePermission(PermissionSubmodule.designation.create, value);
  }

  void onDeactivateDesignationChanged(bool? value) async {
    if (value == null) return;

    deactivateDesignation.value = await updatePermission(
        PermissionSubmodule.designation.deactivate, value);
  }

  void onEditDesignationChanged(bool? value) async {
    if (value == null) return;

    editDesignations.value =
        await updatePermission(PermissionSubmodule.designation.edit, value);
  }

  void onViewDesignationChanged(bool? value) async {
    if (value == null) return;

    viewDesignations.value =
        await updatePermission(PermissionSubmodule.designation.view, value);
  }

  /// Employee

  void onEmployeeAccessChanged(bool? value) async {
    if (value == null) return;

    employeeAccess.value =
        await updatePermission(PermissionSubmodule.employee.access, value);
  }

  void onActivateEmployeeChanged(bool? value) async {
    if (value == null) return;

    activateEmployee.value =
        await updatePermission(PermissionSubmodule.employee.activate, value);
  }

  void onViewEmployeePermissionsChanged(bool? value) async {
    if (value == null) return;

    viewEmployeePermissions.value = await updatePermission(
        PermissionSubmodule.employee.viewEmployeePermissions, value);
  }

  void onEditEmployeePermissionsChanged(bool? value) async {
    if (value == null) return;

    editEmployeePermissions.value = await updatePermission(
        PermissionSubmodule.employee.editEmployeePermissions, value);
  }

  void onCreateEmployeeChanged(bool? value) async {
    if (value == null) return;

    createEmployee.value =
        await updatePermission(PermissionSubmodule.employee.create, value);
  }

  void onDeactivateEmployeeChanged(bool? value) async {
    if (value == null) return;

    deactivateEmployee.value =
        await updatePermission(PermissionSubmodule.employee.deactivate, value);
  }

  void onEditEmployeeChanged(bool? value) async {
    if (value == null) return;

    editEmployee.value =
        await updatePermission(PermissionSubmodule.employee.edit, value);
  }

  void onViewEmployeesChanged(bool? value) async {
    if (value == null) return;

    viewEmployees.value =
        await updatePermission(PermissionSubmodule.employee.view, value);
  }

  /// Configs

  void onConfigsAccessChanged(bool? value) async {
    if (value == null) return;

    configsAccess.value =
        await updatePermission(PermissionSubmodule.config.access, value);
  }

  void onEditQuoteOfTheDayChanged(bool? value) async {
    if (value == null) return;

    editQuoteOfTheDay.value = await updatePermission(
        PermissionSubmodule.config.editQuoteOfTheDay, value);
  }

  void onEditPrefixesChanged(bool? value) async {
    if (value == null) return;

    editPrefixes.value =
        await updatePermission(PermissionSubmodule.config.editPrefixes, value);
  }

  void onEditRolesChanged(bool? value) async {
    if (value == null) return;

    editRoles.value =
        await updatePermission(PermissionSubmodule.config.editRoles, value);
  }

  void onManageTaskStatusChanged(bool? value) async {
    if (value == null) return;

    manageTaskStatus.value = await updatePermission(
        PermissionSubmodule.config.manageTaskStatus, value);
  }

  /// Migration

  void onMigrationAccessChanged(bool? value) async {
    if (value == null) return;

    migrationAccess.value =
        await updatePermission(PermissionSubmodule.migration.access, value);
  }

  /// Service

  void onServiceAccessChanged(bool? value) async {
    if (value == null) return;

    serviceAccess.value =
        await updatePermission(PermissionSubmodule.service.access, value);
  }

  void onApproveServiceChanged(bool? value) async {
    if (value == null) return;

    approveService.value =
        await updatePermission(PermissionSubmodule.service.approve, value);
  }

  void onActivateServiceChanged(bool? value) async {
    if (value == null) return;

    activateService.value =
        await updatePermission(PermissionSubmodule.service.activate, value);
  }

  void onCreateServiceChanged(bool? value) async {
    if (value == null) return;

    createService.value =
        await updatePermission(PermissionSubmodule.service.create, value);
  }

  void onDeactivateServiceChanged(bool? value) async {
    if (value == null) return;

    deactivateService.value =
        await updatePermission(PermissionSubmodule.service.deactivate, value);
  }

  void onEditServiceChanged(bool? value) async {
    if (value == null) return;

    editService.value =
        await updatePermission(PermissionSubmodule.service.edit, value);
  }

  void onViewServicesChanged(bool? value) async {
    if (value == null) return;

    viewServices.value =
        await updatePermission(PermissionSubmodule.service.view, value);
  }

  /// Vertical
  void onVerticalAccessChanged(bool? value) async {
    if (value == null) return;

    verticalAccess.value =
        await updatePermission(PermissionSubmodule.vertical.access, value);
  }

  void onActivateVerticalChanged(bool? value) async {
    if (value == null) return;

    activateVertical.value =
        await updatePermission(PermissionSubmodule.vertical.activate, value);
  }

  void onCreateVerticalChanged(bool? value) async {
    if (value == null) return;

    createVertical.value =
        await updatePermission(PermissionSubmodule.vertical.create, value);
  }

  void onDeactivateVerticalChanged(bool? value) async {
    if (value == null) return;

    deactivateVertical.value =
        await updatePermission(PermissionSubmodule.vertical.deactivate, value);
  }

  void onEditVerticalChanged(bool? value) async {
    if (value == null) return;

    editVertical.value =
        await updatePermission(PermissionSubmodule.vertical.edit, value);
  }

  void onViewVerticalsChanged(bool? value) async {
    if (value == null) return;

    viewVerticals.value =
        await updatePermission(PermissionSubmodule.vertical.view, value);
  }

  /// Client
  void onClientAccessChanged(bool? value) async {
    if (value == null) return;

    clientAccess.value =
        await updatePermission(PermissionSubmodule.client.access, value);
  }

  void onActivateClientChanged(bool? value) async {
    if (value == null) return;

    activateClient.value =
        await updatePermission(PermissionSubmodule.client.activate, value);
  }

  void onCreateClientChanged(bool? value) async {
    if (value == null) return;

    createClient.value =
        await updatePermission(PermissionSubmodule.client.create, value);
  }

  void onDeactivateClientChanged(bool? value) async {
    if (value == null) return;

    deactivateClient.value =
        await updatePermission(PermissionSubmodule.client.deactivate, value);
  }

  void onEditClientChanged(bool? value) async {
    if (value == null) return;

    editClient.value =
        await updatePermission(PermissionSubmodule.client.edit, value);
  }

  void onViewClientsChanged(bool? value) async {
    if (value == null) return;

    viewClients.value =
        await updatePermission(PermissionSubmodule.client.view, value);
  }

  /// Account
  void onAccountAccessChanged(bool? value) async {
    if (value == null) return;

    accountAccess.value =
        await updatePermission(PermissionSubmodule.account.access, value);
  }

  void onActivateAccountChanged(bool? value) async {
    if (value == null) return;

    activateAccount.value =
        await updatePermission(PermissionSubmodule.account.activate, value);
  }

  void onCreateAccountChanged(bool? value) async {
    if (value == null) return;

    createAccount.value =
        await updatePermission(PermissionSubmodule.account.create, value);
  }

  void onDeactivateAccountChanged(bool? value) async {
    if (value == null) return;

    deactivateAccount.value =
        await updatePermission(PermissionSubmodule.account.deactivate, value);
  }

  void onEditAccountChanged(bool? value) async {
    if (value == null) return;

    editAccount.value =
        await updatePermission(PermissionSubmodule.account.edit, value);
  }

  void onViewAccountsChanged(bool? value) async {
    if (value == null) return;

    viewAccounts.value =
        await updatePermission(PermissionSubmodule.account.view, value);
  }

  /// Document
  void onDocumentAccessChanged(bool? value) async {
    if (value == null) return;

    documentAccess.value =
        await updatePermission(PermissionSubmodule.document.access, value);
  }

  void onActivateDocumentChanged(bool? value) async {
    if (value == null) return;

    activateDocument.value =
        await updatePermission(PermissionSubmodule.document.activate, value);
  }

  void onCreateDocumentChanged(bool? value) async {
    if (value == null) return;

    createDocument.value =
        await updatePermission(PermissionSubmodule.document.create, value);
  }

  void onDeactivateDocumentChanged(bool? value) async {
    if (value == null) return;

    deactivateDocument.value =
        await updatePermission(PermissionSubmodule.document.deactivate, value);
  }

  void onEditDocumentChanged(bool? value) async {
    if (value == null) return;

    editDocument.value =
        await updatePermission(PermissionSubmodule.document.edit, value);
  }

  void onViewDocumentsChanged(bool? value) async {
    if (value == null) return;

    viewDocuments.value =
        await updatePermission(PermissionSubmodule.document.view, value);
  }

  /// Agent

  void onAgentAccessChanged(bool? value) async {
    if (value == null) return;

    agentAccess.value =
        await updatePermission(PermissionSubmodule.agent.access, value);
  }

  void onActivateAgentChanged(bool? value) async {
    if (value == null) return;

    activateAgent.value =
        await updatePermission(PermissionSubmodule.agent.activate, value);
  }

  void onCreateAgentChanged(bool? value) async {
    if (value == null) return;

    createAgent.value =
        await updatePermission(PermissionSubmodule.agent.create, value);
  }

  void onDeactivateAgentChanged(bool? value) async {
    if (value == null) return;

    deactivateAgent.value =
        await updatePermission(PermissionSubmodule.agent.deactivate, value);
  }

  void onEditAgentChanged(bool? value) async {
    if (value == null) return;

    editAgent.value =
        await updatePermission(PermissionSubmodule.agent.edit, value);
  }

  void onViewAgentsChanged(bool? value) async {
    if (value == null) return;

    viewAgents.value =
        await updatePermission(PermissionSubmodule.agent.view, value);
  }

  /// Vendor
  void onVendorAccessChanged(bool? value) async {
    if (value == null) return;

    vendorAccess.value =
        await updatePermission(PermissionSubmodule.vendor.access, value);
  }

  void onActivateVendorChanged(bool? value) async {
    if (value == null) return;

    activateVendor.value =
        await updatePermission(PermissionSubmodule.vendor.activate, value);
  }

  void onCreateVendorChanged(bool? value) async {
    if (value == null) return;

    createVendor.value =
        await updatePermission(PermissionSubmodule.vendor.create, value);
  }

  void onDeactivateVendorChanged(bool? value) async {
    if (value == null) return;

    deactivateVendor.value =
        await updatePermission(PermissionSubmodule.vendor.deactivate, value);
  }

  void onEditVendorChanged(bool? value) async {
    if (value == null) return;

    editVendor.value =
        await updatePermission(PermissionSubmodule.vendor.edit, value);
  }

  void onViewVendorsChanged(bool? value) async {
    if (value == null) return;

    viewVendors.value =
        await updatePermission(PermissionSubmodule.vendor.view, value);
  }

  /// Country

  void onCountryAccessChanged(bool? value) async {
    if (value == null) return;

    countryAccess.value =
        await updatePermission(PermissionSubmodule.country.access, value);
  }

  void onActivateCountryChanged(bool? value) async {
    if (value == null) return;

    activateCountry.value =
        await updatePermission(PermissionSubmodule.country.activate, value);
  }

  void onCreateCountryChanged(bool? value) async {
    if (value == null) return;

    createCountry.value =
        await updatePermission(PermissionSubmodule.country.create, value);
  }

  void onDeactivateCountryChanged(bool? value) async {
    if (value == null) return;

    deactivateCountry.value =
        await updatePermission(PermissionSubmodule.country.deactivate, value);
  }

  void onEditCountryChanged(bool? value) async {
    if (value == null) return;

    editCountry.value =
        await updatePermission(PermissionSubmodule.country.edit, value);
  }

  void onViewCountriesChanged(bool? value) async {
    if (value == null) return;

    viewCountries.value =
        await updatePermission(PermissionSubmodule.country.view, value);
  }

  /// State
  void onStateAccessChanged(bool? value) async {
    if (value == null) return;

    stateAccess.value =
        await updatePermission(PermissionSubmodule.state.access, value);
  }

  void onActivateStateChanged(bool? value) async {
    if (value == null) return;

    activateState.value =
        await updatePermission(PermissionSubmodule.state.activate, value);
  }

  void onCreateStateChanged(bool? value) async {
    if (value == null) return;

    createState.value =
        await updatePermission(PermissionSubmodule.state.create, value);
  }

  void onDeactivateStateChanged(bool? value) async {
    if (value == null) return;

    deactivateState.value =
        await updatePermission(PermissionSubmodule.state.deactivate, value);
  }

  void onEditStateChanged(bool? value) async {
    if (value == null) return;

    editState.value =
        await updatePermission(PermissionSubmodule.state.edit, value);
  }

  void onViewStatesChanged(bool? value) async {
    if (value == null) return;

    viewStates.value =
        await updatePermission(PermissionSubmodule.state.view, value);
  }

  /// DocType
  void onDocTypeAccessChanged(bool? value) async {
    if (value == null) return;

    docTypeAccess.value =
        await updatePermission(PermissionSubmodule.docType.access, value);
  }

  void onActivateDocTypeChanged(bool? value) async {
    if (value == null) return;

    activateDocType.value =
        await updatePermission(PermissionSubmodule.docType.activate, value);
  }

  void onCreateDocTypeChanged(bool? value) async {
    if (value == null) return;

    createDocType.value =
        await updatePermission(PermissionSubmodule.docType.create, value);
  }

  void onDeactivateDocTypeChanged(bool? value) async {
    if (value == null) return;

    deactivateDocType.value =
        await updatePermission(PermissionSubmodule.docType.deactivate, value);
  }

  void onEditDocTypeChanged(bool? value) async {
    if (value == null) return;

    editDocType.value =
        await updatePermission(PermissionSubmodule.docType.edit, value);
  }

  void onViewDocTypesChanged(bool? value) async {
    if (value == null) return;

    viewDocTypes.value =
        await updatePermission(PermissionSubmodule.docType.view, value);
  }

  /// District
  void onDistrictAccessChanged(bool? value) async {
    if (value == null) return;

    districtAccess.value =
        await updatePermission(PermissionSubmodule.district.access, value);
  }

  void onActivateDistrictChanged(bool? value) async {
    if (value == null) return;

    activateDistrict.value =
        await updatePermission(PermissionSubmodule.district.activate, value);
  }

  void onCreateDistrictChanged(bool? value) async {
    if (value == null) return;

    createDistrict.value =
        await updatePermission(PermissionSubmodule.district.create, value);
  }

  void onDeactivateDistrictChanged(bool? value) async {
    if (value == null) return;

    deactivateDistrict.value =
        await updatePermission(PermissionSubmodule.district.deactivate, value);
  }

  void onEditDistrictChanged(bool? value) async {
    if (value == null) return;

    editDistrict.value =
        await updatePermission(PermissionSubmodule.district.edit, value);
  }

  void onViewDistrictsChanged(bool? value) async {
    if (value == null) return;

    viewDistricts.value =
        await updatePermission(PermissionSubmodule.district.view, value);
  }

  /// Industry
  void onIndustryAccessChanged(bool? value) async {
    if (value == null) return;

    industryAccess.value =
        await updatePermission(PermissionSubmodule.industry.access, value);
  }

  void onActivateIndustryChanged(bool? value) async {
    if (value == null) return;

    activateIndustry.value =
        await updatePermission(PermissionSubmodule.industry.activate, value);
  }

  void onCreateIndustryChanged(bool? value) async {
    if (value == null) return;

    createIndustry.value =
        await updatePermission(PermissionSubmodule.industry.create, value);
  }

  void onDeactivateIndustryChanged(bool? value) async {
    if (value == null) return;

    deactivateIndustry.value =
        await updatePermission(PermissionSubmodule.industry.deactivate, value);
  }

  void onEditIndustryChanged(bool? value) async {
    if (value == null) return;

    editIndustry.value =
        await updatePermission(PermissionSubmodule.industry.edit, value);
  }

  void onViewIndustriesChanged(bool? value) async {
    if (value == null) return;

    viewIndustries.value =
        await updatePermission(PermissionSubmodule.industry.view, value);
  }

  /// Sub-Industry

  void onSubIndustryAccessChanged(bool? value) async {
    if (value == null) return;

    subIndustryAccess.value =
        await updatePermission(PermissionSubmodule.subIndustry.access, value);
  }

  void onActivateSubIndustryChanged(bool? value) async {
    if (value == null) return;

    activateSubIndustry.value =
        await updatePermission(PermissionSubmodule.subIndustry.activate, value);
  }

  void onCreateSubIndustryChanged(bool? value) async {
    if (value == null) return;

    createSubIndustry.value =
        await updatePermission(PermissionSubmodule.subIndustry.create, value);
  }

  void onDeactivateSubIndustryChanged(bool? value) async {
    if (value == null) return;

    deactivateSubIndustry.value = await updatePermission(
        PermissionSubmodule.subIndustry.deactivate, value);
  }

  void onEditSubIndustryChanged(bool? value) async {
    if (value == null) return;

    editSubIndustry.value =
        await updatePermission(PermissionSubmodule.subIndustry.edit, value);
  }

  void onViewSubIndustriesChanged(bool? value) async {
    if (value == null) return;

    viewSubIndustries.value =
        await updatePermission(PermissionSubmodule.subIndustry.view, value);
  }

  /// Reason

  void onReasonAccessChanged(bool? value) async {
    if (value == null) return;

    reasonAccess.value =
        await updatePermission(PermissionSubmodule.reason.access, value);
  }

  void onActivateReasonChanged(bool? value) async {
    if (value == null) return;

    activateReason.value =
        await updatePermission(PermissionSubmodule.reason.activate, value);
  }

  void onCreateReasonChanged(bool? value) async {
    if (value == null) return;

    createReason.value =
        await updatePermission(PermissionSubmodule.reason.create, value);
  }

  void onDeactivateReasonChanged(bool? value) async {
    if (value == null) return;

    deactivateReason.value =
        await updatePermission(PermissionSubmodule.reason.deactivate, value);
  }

  void onEditReasonChanged(bool? value) async {
    if (value == null) return;

    editReason.value =
        await updatePermission(PermissionSubmodule.reason.edit, value);
  }

  void onViewReasonsChanged(bool? value) async {
    if (value == null) return;

    viewSubIndustries.value =
        await updatePermission(PermissionSubmodule.reason.view, value);
  }

  /// VendorType

  void onVendorTypeAccessChanged(bool? value) async {
    if (value == null) return;

    vendorTypeAccess.value =
        await updatePermission(PermissionSubmodule.vendorType.access, value);
  }

  void onActivateVendorTypeChanged(bool? value) async {
    if (value == null) return;

    activateVendorType.value =
        await updatePermission(PermissionSubmodule.vendorType.activate, value);
  }

  void onCreateVendorTypeChanged(bool? value) async {
    if (value == null) return;

    createVendorType.value =
        await updatePermission(PermissionSubmodule.vendorType.create, value);
  }

  void onDeactivateVendorTypeChanged(bool? value) async {
    if (value == null) return;

    deactivateVendorType.value = await updatePermission(
        PermissionSubmodule.vendorType.deactivate, value);
  }

  void onEditVendorTypeChanged(bool? value) async {
    if (value == null) return;

    editVendorType.value =
        await updatePermission(PermissionSubmodule.vendorType.edit, value);
  }

  void onViewVendorTypesChanged(bool? value) async {
    if (value == null) return;

    viewVendorTypes.value =
        await updatePermission(PermissionSubmodule.vendorType.view, value);
  }

  /// PasswordSite

  void onPasswordSiteAccessChanged(bool? value) async {
    if (value == null) return;

    passwordSiteAccess.value =
        await updatePermission(PermissionSubmodule.passwordSite.access, value);
  }

  void onActivatePasswordSiteChanged(bool? value) async {
    if (value == null) return;

    activatePasswordSite.value = await updatePermission(
        PermissionSubmodule.passwordSite.activate, value);
  }

  void onCreatePasswordSiteChanged(bool? value) async {
    if (value == null) return;

    createPasswordSite.value =
        await updatePermission(PermissionSubmodule.passwordSite.create, value);
  }

  void onDeactivatePasswordSiteChanged(bool? value) async {
    if (value == null) return;

    deactivatePasswordSite.value = await updatePermission(
        PermissionSubmodule.passwordSite.deactivate, value);
  }

  void onEditPasswordSiteChanged(bool? value) async {
    if (value == null) return;

    editPasswordSite.value =
        await updatePermission(PermissionSubmodule.passwordSite.edit, value);
  }

  void onViewPasswordSitesChanged(bool? value) async {
    if (value == null) return;

    viewPasswordSites.value =
        await updatePermission(PermissionSubmodule.passwordSite.view, value);
  }

  /// Sales

  /// Enquiry
  void onEnquiryAccessChanged(bool? value) async {
    if (value == null) return;

    enquiryAccess.value =
        await updatePermission(PermissionSubmodule.enquiry.access, value);
  }

  void onActivateEnquiryChanged(bool? value) async {
    if (value == null) return;

    activateEnquiry.value =
        await updatePermission(PermissionSubmodule.enquiry.activate, value);
  }

  void onCreateEnquiryChanged(bool? value) async {
    if (value == null) return;

    createEnquiry.value =
        await updatePermission(PermissionSubmodule.enquiry.create, value);
  }

  void onDeactivateEnquiryChanged(bool? value) async {
    if (value == null) return;

    deactivateEnquiry.value =
        await updatePermission(PermissionSubmodule.enquiry.deactivate, value);
  }

  void onEditAllEnquiriesChanged(bool? value) async {
    if (value == null) return;

    editAllEnquiries.value =
        await updatePermission(PermissionSubmodule.enquiry.edit, value);
  }

  void onEditOwnEnquiriesChanged(bool? value) async {
    if (value == null) return;

    editOwnEnquiries.value =
        await updatePermission(PermissionSubmodule.enquiry.editOwn, value);
  }

  void onViewAllEnquiriesChanged(bool? value) async {
    if (value == null) return;

    viewAllEnquiries.value =
        await updatePermission(PermissionSubmodule.enquiry.view, value);
  }

  void onViewOwnEnquiriesChanged(bool? value) async {
    if (value == null) return;

    viewOwnEnquiries.value =
        await updatePermission(PermissionSubmodule.enquiry.viewOwn, value);
  }

  void onAssignEmployeeChanged(bool? value) async {
    if (value == null) return;

    assignEmployee.value = await updatePermission(
        PermissionSubmodule.enquiry.assignEmployee!, value);
  }

  /// Tasks
  void onTaskAccessChanged(bool? value) async {
    if (value == null) return;

    taskAccess.value =
        await updatePermission(PermissionSubmodule.task.access, value);
  }

  void onActivateTaskChanged(bool? value) async {
    if (value == null) return;

    activateTask.value =
        await updatePermission(PermissionSubmodule.task.activate, value);
  }

  void onCreateTaskChanged(bool? value) async {
    if (value == null) return;

    createTask.value =
        await updatePermission(PermissionSubmodule.task.create, value);
  }

  void onDeactivateTaskChanged(bool? value) async {
    if (value == null) return;

    deactivateTask.value =
        await updatePermission(PermissionSubmodule.task.deactivate, value);
  }

  void onEditAllTaskChanged(bool? value) async {
    if (value == null) return;

    editAllTasks.value =
        await updatePermission(PermissionSubmodule.task.edit, value);
  }

  void onEditOwnTaskChanged(bool? value) async {
    if (value == null) return;

    editOwnTasks.value =
        await updatePermission(PermissionSubmodule.task.editOwn, value);
  }

  void onViewAllTasksChanged(bool? value) async {
    if (value == null) return;

    viewAllTasks.value =
        await updatePermission(PermissionSubmodule.task.view, value);
  }

  void onViewOwnTasksChanged(bool? value) async {
    if (value == null) return;

    viewOwnTasks.value =
        await updatePermission(PermissionSubmodule.task.viewOwn, value);
  }

  /// Jobs
  void onJobAccessChanged(bool? value) async {
    if (value == null) return;

    jobAccess.value =
        await updatePermission(PermissionSubmodule.job.access, value);
  }

  void onActivateJobChanged(bool? value) async {
    if (value == null) return;

    activateJob.value =
        await updatePermission(PermissionSubmodule.job.activate, value);
  }

  void onCreateJobChanged(bool? value) async {
    if (value == null) return;

    createJob.value =
        await updatePermission(PermissionSubmodule.job.create, value);
  }

  void onDeactivateJobChanged(bool? value) async {
    if (value == null) return;

    deactivateJob.value =
        await updatePermission(PermissionSubmodule.job.deactivate, value);
  }

  void onEditAllJobChanged(bool? value) async {
    if (value == null) return;

    editAllJobs.value =
        await updatePermission(PermissionSubmodule.job.edit, value);
  }

  void onEditOwnJobChanged(bool? value) async {
    if (value == null) return;

    editOwnJobs.value =
        await updatePermission(PermissionSubmodule.job.editOwn, value);
  }

  void onViewAllJobsChanged(bool? value) async {
    if (value == null) return;

    viewAllJobs.value =
        await updatePermission(PermissionSubmodule.job.view, value);
  }

  void onViewOwnJobsChanged(bool? value) async {
    if (value == null) return;

    viewOwnJobs.value =
        await updatePermission(PermissionSubmodule.job.viewOwn, value);
  }
}
