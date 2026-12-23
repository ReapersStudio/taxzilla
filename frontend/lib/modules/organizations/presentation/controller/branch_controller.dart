import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/branches/branches_usecase.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/employees/employees_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/domain/entities/users_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class BranchController extends GetxController {
  final BranchesUsecase _branchesUsecase;
  final EmployeesUsecase _employeesUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxBool isFetchingBranch = false.obs;
  Rx<Branch>? branch;
  RxList<UserData> employees = <UserData>[].obs;
  RxBool isFetchingEmployees = false.obs;

  RxString id = ''.obs;
  RxBool isUpdatingBranch = false.obs;
  Rx<TextFieldState> doorNoState = TextFieldState().obs;
  Rx<TextFieldState> floorState = TextFieldState().obs;
  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> descriptionState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> addressLine1State = TextFieldState().obs;
  Rx<TextFieldState> addressLine2State = TextFieldState().obs;
  Rx<TextFieldState> stateState = TextFieldState().obs;
  Rx<State>? selectedState;
  Rx<TextFieldState> districtState = TextFieldState().obs;
  Rx<District>? selectedDistrict;
  Rx<TextFieldState> countryState = TextFieldState().obs;
  Rx<Country>? selectedCountry;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> pincodeState = TextFieldState().obs;
  RxBool isWhatsApp = false.obs;
  RxBool isEditMode = false.obs;
  RxBool isInvalidObjectId = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;

  BranchController(
    this._branchesUsecase,
    this._dashboardController,
    this._employeesUsecase,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    countryCodeState.value.controller.text = '91';

    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;
    isInvalidObjectId.value = false;

    getBranchDetails();
  }

  bool isValidObjectId(String id) {
    if (id.length != 24) return false;
    return RegExp(r'^[0-9a-fA-F]+$').hasMatch(id);
  }

  void getBranchDetails() {
    if (isValidObjectId(id.value)) {
      getBranchDetailsWithID(id.value);
      return;
    }

    isInvalidObjectId.value = true;
    return;
  }

  void getEmployeesOfBranch(String id) async {
    if (isFetchingEmployees.value) return;

    isFetchingEmployees(true);

    final DataResponse<UsersData> response =
        await _employeesUsecase.getEmployees(branches: [id]);

    if (response.status.isNotSuccess) {
      isFetchingEmployees(false);
      return Get.context
          ?.showError('Get Employees', message: response.message ?? '');
    }

    employees.value = response.data?.items ?? [];
    isFetchingEmployees(false);
  }

  Future<void> getBranchDetailsWithID(String id) async {
    if (isFetchingBranch.value) return;

    getEmployeesOfBranch(id);

    isFetchingBranch(true);

    final DataResponse<Branch> response =
        await _branchesUsecase.getBranchDetails(id: id);

    if (response.status.isNotSuccess) {
      isFetchingBranch(false);
      return Get.context
          ?.showError('Get Branch', message: response.message ?? '');
    }

    stroeBranchData(response.data);
    setBranch();
    isFetchingBranch(false);
  }

  void stroeBranchData(Branch? data) {
    if (data == null) {
      isInvalidObjectId(true);
      return branch = null;
    }

    if (branch != null) {
      branch!.value = data;
      return;
    }
    branch = data.obs;
    if (branch == null) {
      isInvalidObjectId(true);
    } else {
      isInvalidObjectId(false);
    }
  }

  void onActivateOrDeactivate() async {
    if (branch == null || isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating(true);

    final DataResponse<Branch> response = branch!.value.isActive == true
        ? await _branchesUsecase.deactivateBranch(id: branch!.value.id)
        : await _branchesUsecase.activateBranch(id: branch!.value.id);

    handleResponse(
        response,
        branch!.value.isActive == true
            ? TrConstants.deactivateBranch.tr
            : TrConstants.activateBranch.tr);
  }

  void handleResponse(DataResponse<Branch> response, String title) {
    if (response.status.isNotSuccess) {
      Get.context?.showError(title, message: response.message);
      clear();
      return;
    }

    Get.context?.showSuccess(response.message);
    clear();
    getBranchDetailsWithID(branch!.value.id);
    _eventService.addEvent(AppEvents.refreshBranches);
  }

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

  bool get _isDescriptionValid {
    if (descriptionState.text.isEmpty) {
      descriptionState.error(TrConstants.descriptionCannotBeEmpty.tr);
      return false;
    }

    descriptionState.clearError();
    return true;
  }

  bool get _isDoorNoValid {
    if (doorNoState.text.isEmpty) {
      doorNoState.error('Door number cannot be empty');
      return false;
    }
    doorNoState.clearError();

    return true;
  }

  bool get _isAddressLine1Valid {
    if (addressLine1State.text.isEmpty) {
      addressLine1State.error(TrConstants.addressLineOneCannotBeEmpty.tr);
      return false;
    }

    addressLine1State.clearError();
    return true;
  }

  bool get _isPincodeValid {
    if (pincodeState.text.isEmpty) {
      pincodeState.error(TrConstants.pinCodeCannotBeEmpty.tr);
      return false;
    }

    if (pincodeState.text.length < 6) {
      pincodeState.error(TrConstants.pinCodeMustBe.tr);
      return false;
    }

    pincodeState.clearError();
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

  void onCountryCodeChange(String? code) {
    isFetchingBranch.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingBranch.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  void onDistrictChange(District? district) {
    if (district == null) return;

    isFetchingBranch.value = true;
    districtState.value.controller.text = district.name ?? '';
    if (selectedDistrict == null) {
      selectedDistrict = district.obs;
      isFetchingBranch.value = false;
      return;
    }

    selectedDistrict!.value = district;
    isFetchingBranch.value = false;
  }

  bool get _isDistrictValid {
    if (districtState.text.isEmpty) {
      districtState.error(TrConstants.districtCannotBeEmpty.tr);
      return false;
    }
    districtState.clearError();
    return true;
  }

  void onStateChange(State? state) {
    if (state == null) return;

    isFetchingBranch.value = true;
    stateState.value.controller.text = state.name ?? '';
    _eventService.addEventWithData(AppEvents.getDistrictsState, state.name);

    if (selectedState == null) {
      selectedState = state.obs;
      isFetchingBranch.value = false;
      return;
    }

    selectedState!.value = state;
    isFetchingBranch.value = false;
  }

  bool get _isStateValid {
    if (stateState.text.isEmpty) {
      stateState.error(TrConstants.stateCannotBeEmpty.tr);
      return false;
    }
    stateState.clearError();
    return true;
  }

  void onCountryChange(Country? country) {
    if (country == null) return;

    isFetchingBranch.value = true;
    countryState.value.controller.text = country.name ?? '';
    _eventService.addEventWithData(AppEvents.getStatesOfCountry, country.name);

    if (selectedCountry == null) {
      selectedCountry = country.obs;
      isFetchingBranch.value = false;
      return;
    }

    selectedCountry!.value = country;
    isFetchingBranch.value = false;
  }

  bool get _isCountryValid {
    if (countryState.text.isEmpty) {
      countryState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryState.clearError();
    return true;
  }

  bool get _isUpdateBranchValid =>
      _isNameValid &&
      _isDescriptionValid &&
      _isEmailValid &&
      _isCountryCodeValid &&
      _isPhoneNumberValid &&
      _isAddressLine1Valid &&
      _isDistrictValid &&
      _isStateValid &&
      _isCountryValid &&
      _isPincodeValid &&
      _isDoorNoValid;

  Future<void> updateBranch() async {
    if (isUpdatingBranch.value || !_isUpdateBranchValid) return;

    isUpdatingBranch.value = true;

    final response = await _branchesUsecase.updateBranch(
      id: id.string,
      name: nameState.text,
      description: descriptionState.text,
      email: emailState.text,
      doorNo: doorNoState.text,
      floor: floorState.text,
      line1: addressLine1State.text,
      line2: addressLine2State.text,
      district: districtState.text,
      state: stateState.text,
      country: countryState.text,
      pincode: int.tryParse(pincodeState.text) ?? 0,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: true,
      isWhatsApp: isWhatsApp.value,
    );
    if (response.status.isNotSuccess) {
      isUpdatingBranch.value = false;
      setBranch();
      return Get.context?.showError(TrConstants.updateBranch.tr,
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    isEditMode.value = false;
    getBranchDetailsWithID(id.value);
    isUpdatingBranch.value = false;
  }

  void setBranch() {
    if (branch == null) return;

    nameState.value.controller.text = branch!.value.name ?? '';
    descriptionState.value.controller.text = branch!.value.description ?? '';
    emailState.value.controller.text = branch!.value.email ?? '';
    if (branch!.value.contactNumbers.isNotNullOrEmpty()) {
      countryCodeState.value.controller.text =
          branch!.value.contactNumbers![0].countryCode.toString();
      mobileNumberState.value.controller.text =
          branch!.value.contactNumbers![0].number.toString();
      isWhatsApp.value = branch!.value.contactNumbers![0].isWhatsApp ?? false;
    }

    doorNoState.value.controller.text = branch!.value.address?.doorNo ?? '';
    floorState.value.controller.text = branch!.value.address?.floor ?? '';
    addressLine1State.value.controller.text =
        branch!.value.address?.line1 ?? '';
    addressLine2State.value.controller.text =
        branch!.value.address?.line2 ?? '';
    stateState.value.controller.text = branch!.value.address?.state ?? '';
    districtState.value.controller.text = branch!.value.address?.district ?? '';
    countryState.value.controller.text = branch!.value.address?.country ?? '';
    pincodeState.value.controller.text =
        branch!.value.address?.pincode?.toString() ?? '';
  }

  void editBranch() {
    isEditMode.toggle();
    if (!isEditMode.value) setBranch();
  }

  void onActivateDeactivate() async {
    if (branch == null) return;

    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse<Branch> response = branch!.value.isActive == true
        ? await _branchesUsecase.deactivateBranch(id: branch!.value.id)
        : await _branchesUsecase.activateBranch(id: branch!.value.id);

    handleResponse(
        response,
        branch!.value.isActive == true
            ? TrConstants.activateClient.tr
            : TrConstants.deactivateClient.tr);
  }

  void clear() {
    isUpdatingBranch.value = false;
    isEditMode.value = false;
    isActivatingOrDeactivating.value = false;
  }

  @override
  void dispose() {
    Get.reset();
    super.dispose();
  }
}
