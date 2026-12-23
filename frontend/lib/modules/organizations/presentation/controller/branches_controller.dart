import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/filter_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/branches/branches_usecase.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/resources/sort_by.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class BranchesController extends GetxController {
  final BranchesUsecase _branchesUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxList<Branch> branches = <Branch>[].obs;
  RxBool isFetchingBranches = false.obs;

  RxBool isCreatingBranch = false.obs;
  RxBool isPermissionDenied = false.obs;

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> descriptionState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> doorNoState = TextFieldState().obs;
  Rx<TextFieldState> floorState = TextFieldState().obs;
  Rx<TextFieldState> addressLine1State = TextFieldState().obs;
  Rx<TextFieldState> addressLine2State = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryState = TextFieldState().obs;
  Rx<Country>? selectedCountry;
  Rx<TextFieldState> stateState = TextFieldState().obs;
  Rx<State>? selectedState;
  Rx<TextFieldState> districtState = TextFieldState().obs;
  Rx<District>? selectedDistrict;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> pincodeState = TextFieldState().obs;
  Rx<TextFieldState> sortByTypeState = TextFieldState().obs;
  Rx<SortBy> selectedSortByType = SortBy.nameBy.obs;
  RxBool isAscending = true.obs;
  RxBool isWhatsApp = false.obs;

  RxnInt hoveredCardIndex = RxnInt(null);

  late PopoverController popoverController;
  Rx<FilterType?> selectedStatusType = FilterType.active.obs;
  RxString selectedCountryName = ''.obs;
  RxString selectedStateName = ''.obs;
  RxString selectedDistrictName = ''.obs;
  RxList<Country> countriesFilteredData = <Country>[].obs;
  Rx<TextFieldState> countriesFilterState = TextFieldState().obs;
  RxList<State> statesFilteredData = <State>[].obs;
  Rx<TextFieldState> statesFilterState = TextFieldState().obs;
  RxList<District> districtsFilteredData = <District>[].obs;
  Rx<TextFieldState> districtsFilterState = TextFieldState().obs;

  RxBool isActive = true.obs;
  RxBool isRadioSelected = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  bool? get statusType => selectedStatusType.value == FilterType.any
      ? null
      : selectedStatusType.value == FilterType.active
          ? true
          : false;

  String? get sortOrderType => isAscending.value ? 'asc' : 'desc';

  BranchesController(
    this._branchesUsecase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    countryCodeState.value.controller.text = '91';

    _eventService.listenEvent(AppEvents.refreshBranches, () => getBranches());

    getBranches();
    popoverController = PopoverController();
  }

  bool get _isCreateBranchValid =>
      _isNameValid &&
      _isDescriptionValid &&
      _isEmailValid &&
      _isCountryCodeValid &&
      _isPhoneNumberValid &&
      _isAddressLine1Valid &&
      _isDoorNoValid &&
      _isCountryValid &&
      _isStateValid &&
      _isDistrictValid &&
      _isPincodeValid;

  /// Get Branches
  Future<void> getBranches() async {
    if (isFetchingBranches.value) return;

    isFetchingBranches(true);

    final DataResponse<List<Branch>> response =
        await _branchesUsecase.getBranches(
      countries: countriesFilteredData.map((e) => e.id).toList(),
      states: statesFilteredData.map((e) => e.id).toList(),
      districts: districtsFilteredData.map((e) => e.id).toList(),
      sortBy: selectedSortByType.value.id,
      sortOrder: sortOrderType,
      isActive: statusType,
    );
    if (response.status.isNotSuccess) {
      isFetchingBranches(false);
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return;
    }

    branches.value = response.data ?? [];
    isFetchingBranches(false);
  }

  void hoveredOnBranchCard(bool isHovered, int index) {
    hoveredCardIndex.value = isHovered ? index : null;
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
    isFetchingBranches.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingBranches.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  bool get _isDistrictValid {
    if (districtState.text.isEmpty) {
      districtState.error(TrConstants.districtCannotBeEmpty.tr);
      return false;
    }
    districtState.clearError();
    return true;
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

    isFetchingBranches.value = true;
    countryState.value.controller.text = country.name ?? '';
    _eventService.addEventWithData(AppEvents.getStatesOfCountry, country.name);

    if (selectedCountry == null) {
      selectedCountry = country.obs;
      isFetchingBranches.value = false;
      return;
    }

    selectedCountry!.value = country;
    isFetchingBranches.value = false;
  }

  void onStateChange(State? state) {
    if (state == null) return;

    isFetchingBranches.value = true;
    stateState.value.controller.text = state.name ?? '';
    _eventService.addEventWithData(AppEvents.getDistrictsState, state.name);

    if (selectedState == null) {
      selectedState = state.obs;
      isFetchingBranches.value = false;
      return;
    }

    selectedState!.value = state;
    isFetchingBranches.value = false;
  }

  void onDistrictChange(District? district) {
    if (district == null) return;

    isFetchingBranches.value = true;
    districtState.value.controller.text = district.name ?? '';
    if (selectedDistrict == null) {
      selectedDistrict = district.obs;
      isFetchingBranches.value = false;
      return;
    }

    selectedDistrict!.value = district;
    isFetchingBranches.value = false;
  }

  bool get _isCountryValid {
    if (countryState.text.isEmpty) {
      countryState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryState.clearError();
    return true;
  }

  void createBranch() async {
    if (isCreatingBranch.value || !_isCreateBranchValid) return;

    isCreatingBranch.value = true;

    final DataResponse<Branch> response = await _branchesUsecase.createBranch(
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
      isCreatingBranch.value = false;
      return Get.context
          ?.showError('Create Branch', message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');

    closeDrawer();
    clear();
    getBranches();
    isCreatingBranch.value = false;
  }

  void clear() {
    countryCodeState.value.controller.text = '91';
    nameState.clear();
    descriptionState.clear();
    emailState.clear();
    addressLine1State.clear();
    addressLine2State.clear();
    mobileNumberState.clear();
    stateState.clear();
    districtState.clear();
    countryState.clear();
    pincodeState.clear();
    isWhatsApp = false.obs;
  }

  void openDrawer() {
    scaffoldKey.currentState?.openEndDrawer();
  }

  void closeDrawer() {
    scaffoldKey.currentState?.closeEndDrawer();
  }

  void openBranch(String id) {
    Get.toNamed(
      '${AppRoutes.branches}/$id',
      id: _dashboardController.id,
    );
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

  void onFilter() {
    onPopOverClose();
    getBranches();
  }

  void onSortOrderChange() {
    isAscending(!isAscending.value);
  }

  void onFilterClear() {
    if (countriesFilteredData.isNotEmpty ||
        statesFilteredData.isNotEmpty ||
        districtsFilteredData.isNotEmpty ||
        selectedStatusType.value != FilterType.active ||
        selectedSortByType.value != SortBy.nameBy ||
        !isAscending.value) {
      countriesFilteredData.clear();
      statesFilteredData.clear();
      districtsFilteredData.clear();
      selectedStatusType.value = FilterType.active;
      selectedSortByType.value = SortBy.nameBy;
      isAscending.value = true;

      return onFilter();
    }
    onPopOverClose();
  }

  void onPopOverClose() {
    popoverController.close();
  }
}
