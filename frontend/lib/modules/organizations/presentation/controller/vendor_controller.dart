import 'package:extension_kit/extension_kit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter/services.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/organizations/domain/usecases/vendors/vendors_usecase.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/vendor/widget/vendor_profile_dialog.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class VendorController extends GetxController {
  RxBool isProfileHovered = false.obs;
  final UsersUsecase _usersUsecase;
  final VendorsUsecase _vendorUsecase;
  final EventService _eventService;
  final DashboardController _dashboardController;

  RxString id = ''.obs;

  RxBool isFetchingVendor = false.obs;
  RxList<VendorType> selectedVendorTypes = <VendorType>[].obs;

  RxBool isPermissionDenied = false.obs;
  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> genderState = TextFieldState().obs;
  Rx<TextFieldState> vendorTypeState = TextFieldState().obs;

  /// Contact Info
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  RxBool isPrimary = true.obs;
  RxBool isWhatsApp = false.obs;

  /// Other Info
  Rx<TextFieldState> doorNoState = TextFieldState().obs;
  Rx<TextFieldState> floorState = TextFieldState().obs;
  Rx<TextFieldState> addressLine1State = TextFieldState().obs;
  Rx<TextFieldState> addressLine2State = TextFieldState().obs;
  Rx<TextFieldState> landmarkState = TextFieldState().obs;
  Rx<TextFieldState> countryState = TextFieldState().obs;
  Rx<Country>? selectedCountry;
  Rx<TextFieldState> stateState = TextFieldState().obs;
  Rx<State>? selectedState;
  Rx<TextFieldState> districtState = TextFieldState().obs;
  Rx<District>? selectedDistrict;
  Rx<TextFieldState> pincodeState = TextFieldState().obs;
  Rx<DateTime>? dob;
  Rx<TextFieldState> dobState = TextFieldState().obs;
  RxBool isEditOther = false.obs;
  RxBool isUpdatingOtherInfo = false.obs;

  RxBool isActivatingOrDeactivating = false.obs;
  RxBool isUpdatingVendor = false.obs;

  RxBool isUpdatingBasicInfo = false.obs;
  RxBool isEditBasic = false.obs;

  RxBool isUpdatingContactInfo = false.obs;
  RxBool isEditContact = false.obs;

  Rx<PlatformFile>? selectedFile;

  Rx<UserData>? vendor;
  RxBool isUpdatingProfile = false.obs;

  VendorController(
    this._usersUsecase,
    this._vendorUsecase,
    this._eventService,
    this._dashboardController,
  );

  @override
  void onInit() {
    super.onInit();
    countryCodeState.value.controller.text = '91';

    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    getVendor();
  }

  void getVendor() async {
    if (isFetchingVendor.value) return;

    isFetchingVendor.value = true;

    final DataResponse<UserData> response =
        await _vendorUsecase.getVendorsDetailsById(id.value);

    if (response.status.isNotSuccess) {
      isFetchingVendor.value = false;
      isPermissionDenied.value = response.status.isPermissionDenied;
      if (isPermissionDenied.value) return;

      return Get.context?.showError('Vendor', message: response.message);
    }

    isFetchingVendor.value = false;

    setVendor(response.data);
  }

  void setVendor(UserData? vendor) {
    if (vendor == null) return;

    nameState.value.controller.text = vendor.user?.name?.fullName ?? '';
    onSelectGender(vendor.user?.gender);
    emailState.value.controller.text = vendor.user?.email ?? '';
    mobileNumberState.value.controller.text =
        vendor.user?.contactNumber?.number?.toString() ?? '';
    countryCodeState.value.controller.text =
        vendor.user?.contactNumber?.countryCode?.toString() ?? '91';
    isPrimary.value = vendor.user?.contactNumber?.isPrimary ?? false;
    isWhatsApp.value = vendor.user?.contactNumber?.isWhatsApp ?? false;
    doorNoState.value.controller.text = vendor.user?.address?.doorNo ?? '';
    floorState.value.controller.text = vendor.user?.address?.floor ?? '';
    addressLine1State.value.controller.text = vendor.user?.address?.line1 ?? '';
    addressLine2State.value.controller.text = vendor.user?.address?.line2 ?? '';
    landmarkState.value.controller.text = vendor.user?.address?.landMark ?? '';
    countryState.value.controller.text = vendor.user?.address?.country ?? '';
    stateState.value.controller.text = vendor.user?.address?.state ?? '';
    districtState.value.controller.text = vendor.user?.address?.district ?? '';
    pincodeState.value.controller.text =
        vendor.user?.address?.pincode?.toString() ?? '';
    setDOB(vendor.user?.dob);

    selectedVendorTypes.value = vendor.vendorTypes ?? [];

    if (this.vendor == null) {
      this.vendor = vendor.obs;
      return;
    }
    this.vendor!.value = vendor;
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
          : Get.dialog(const VendorProfileDialog()).whenComplete(() {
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

  void updateVendorProfilePicture() async {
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

    final DataResponse response = await _usersUsecase.updateProfilePicture(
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

    getVendor();
    isUpdatingProfile.value = false;
    return Get.context?.showSuccess(response.message ?? '');
  }

  void onCountryCodeChange(String? code) {
    isFetchingVendor.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingVendor.value = false;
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

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  bool get _isVendorBasicDetailValid => _isNameValid && _isGenderValid;

  bool get _isVendorContactDetailValid =>
      _isEmailValid && _isCountryCodeValid && _isPhoneNumberValid;

  void updateBasicInfo() async {
    if (vendor == null || !_isVendorBasicDetailValid) return;

    if (isUpdatingBasicInfo.value) return;

    isUpdatingBasicInfo.value = true;

    final DataResponse response = await _usersUsecase.updateUserBasicDetails(
      id: vendor!.value.id,
      gender: genderState.text,
      first: nameState.text,
      dob: dob?.value,
    );

    handleResponse(response);
  }

  void updateContactInfo() async {
    if (vendor == null || !_isVendorContactDetailValid) return;

    if (isUpdatingContactInfo.value) return;

    isUpdatingContactInfo.value = true;

    final DataResponse response = await _usersUsecase.updateUserContactInfo(
      id: vendor!.value.id,
      email: emailState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: isPrimary.value,
      isWhatsApp: isWhatsApp.value,
    );

    handleResponse(response);
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isUpdatingBasicInfo.value = false;
      isUpdatingContactInfo.value = false;
      isActivatingOrDeactivating.value = false;
      return Get.context?.showError(title ?? (TrConstants.updateAgent.tr),
          message: response.message ?? '');
    }

    _eventService.addEvent(AppEvents.vendorUpdated);
    Get.context?.showSuccess(response.message ?? '');
    clear();
    getVendor();
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onActivateDeactivate() async {
    if (vendor == null) {
      return Get.context?.showError('Unable to find Vendor');
    }

    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse response = vendor!.value.isActive == true
        ? await _vendorUsecase.deactivateVendor(vendor!.value.id)
        : await _vendorUsecase.activateVendor(vendor!.value.id);

    handleResponse(response,
        title: vendor!.value.isActive == true
            ? TrConstants.activateVendor.tr
            : TrConstants.deactivateVendor.tr);
  }

  void editBasic() {
    isEditBasic.toggle();

    if (!isEditBasic.value) return setVendor(vendor?.value);
    if (isEditBasic.value) {
      isEditContact.value = false;
      isEditOther.value = false;
    }
  }

  void editContact() {
    isEditContact.toggle();
    if (!isEditContact.value) return setVendor(vendor?.value);
    if (isEditContact.value) {
      isEditBasic.value = false;
      isEditOther.value = false;
    }
  }

  void editOtherInfo() {
    isEditOther.toggle();
    if (!isEditOther.value) return setVendor(vendor?.value);
    if (isEditOther.value) {
      isEditBasic.value = false;
      isEditContact.value = false;
    }
  }

  void onSelectVendorType(VendorType? type) {
    if (type == null) return;

    isFetchingVendor.value = true;
    if (selectedVendorTypes.any((e) => e.id == type.id)) {
      selectedVendorTypes.removeWhere((e) => e.id == type.id);
    } else {
      selectedVendorTypes.add(type);
    }

    isFetchingVendor.value = false;

    updateVendorType();
  }

  void updateVendorType() async {
    if (isUpdatingVendor.value || selectedVendorTypes.isEmpty) return;

    isUpdatingVendor.value = true;

    final DataResponse<UserData> response = await _vendorUsecase.updateVendor(
      id: vendor!.value.id,
      vendorTypes: selectedVendorTypes,
    );

    if (response.status.isNotSuccess) {
      isUpdatingVendor.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    setVendor(response.data);
    isUpdatingVendor.value = false;
  }

  /// Update Contact Info
  void selectDOB() async {
    final date = await selectDate(vendor?.value.user?.dob, 'Date of Birth');

    setDOB(date);
  }

  void setDOB(DateTime? selectedDate) {
    if (selectedDate == null) return;

    dobState.value.controller.text = selectedDate.toDDMMMYYYYWithSpace;

    if (dob == null) {
      dob = selectedDate.obs;
      return;
    }

    dob!.value = selectedDate;
  }

  void onSelectGender(String? value) {
    genderState.value.controller.text = value ?? '';
  }

  void onCountryChange(Country? country) {
    if (country == null) return;

    isFetchingVendor.value = true;
    countryState.value.controller.text = country.name ?? '';
    _eventService.addEventWithData(AppEvents.getStatesOfCountry, country.name);

    if (selectedCountry == null) {
      selectedCountry = country.obs;
      isFetchingVendor.value = false;
      return;
    }

    selectedCountry!.value = country;
    isFetchingVendor.value = false;
  }

  void onStateChange(State? state) {
    if (state == null) return;

    isFetchingVendor.value = true;
    stateState.value.controller.text = state.name ?? '';
    _eventService.addEventWithData(AppEvents.getDistrictsState, state.name);

    if (selectedState == null) {
      selectedState = state.obs;
      isFetchingVendor.value = false;
      return;
    }

    selectedState!.value = state;
    isFetchingVendor.value = false;
  }

  void onDistrictChange(District? district) {
    if (district == null) return;

    isFetchingVendor.value = true;
    districtState.value.controller.text = district.name ?? '';
    if (selectedDistrict == null) {
      selectedDistrict = district.obs;
      isFetchingVendor.value = false;
      return;
    }

    selectedDistrict!.value = district;
    isFetchingVendor.value = false;
  }

  bool get _isNameValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();
    return true;
  }

  bool get _isGenderValid {
    if (genderState.text.isEmpty) {
      genderState.error(TrConstants.genderCannotBeEmpty.tr);
      return false;
    }
    genderState.clearError();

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

  bool get _isAddressValid {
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

  bool get _isCountryValid {
    if (countryState.text.isEmpty) {
      countryState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryState.clearError();
    return true;
  }

  bool get _isUpdateOtherInfoValid =>
      _isDoorNoValid &&
      _isAddressValid &&
      _isCountryValid &&
      _isStateValid &&
      _isDistrictValid &&
      _isPincodeValid;

  void updateOtherInfo() async {
    if (vendor == null) {
      return Get.context?.showError('Vendor not found');
    }
    if (!_isUpdateOtherInfoValid) return;

    if (isUpdatingOtherInfo.value) return;

    isUpdatingOtherInfo.value = true;

    final DataResponse response = await _usersUsecase.updateUserAddressInfo(
      id: vendor!.value.id,
      doorNo: doorNoState.trimmed,
      line1: addressLine1State.trimmed,
      line2: addressLine2State.text.isEmpty ? null : addressLine2State.trimmed,
      pincode: int.tryParse(pincodeState.trimmed)!,
      floor: floorState.text.isEmpty ? null : floorState.trimmed,
      landMark: landmarkState.text.isEmpty ? null : landmarkState.trimmed,
      country: countryState.trimmed,
      district: districtState.trimmed,
      state: stateState.trimmed,
    );

    if (response.status.isNotSuccess) {
      isUpdatingOtherInfo.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    clear();
    Get.context?.showSuccess(response.message ?? '');
    isUpdatingOtherInfo.value = false;
    getVendor();
  }

  Future<DateTime?> selectDate(DateTime? initialDate, String title) async {
    if (Get.context == null) return null;
    return await showDatePicker(
      context: Get.context!,
      lastDate: DateTime.now(),
      firstDate: AppConstants.firstDate,
      helpText: title,
      initialDate: initialDate ?? DateTime.now(),
    );
  }

  void clear() {
    countryCodeState.value.controller.text = '91';
    nameState.clear();
    emailState.clear();
    mobileNumberState.clear();
    isUpdatingContactInfo.value = false;
    isUpdatingBasicInfo.value = false;
    isUpdatingProfile.value = false;
    isActivatingOrDeactivating.value = false;
    vendor = null;
    isEditBasic.value = false;
    isEditContact.value = false;
    isEditOther.value = false;
  }
}
