import 'package:extension_kit/extension_kit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter/services.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/client/domain/entities/accounts.dart';
import 'package:taxzilla_app/modules/client/domain/entities/client.dart';
import 'package:taxzilla_app/modules/client/domain/resource/enum/account_type.dart';
import 'package:taxzilla_app/modules/client/domain/usecases/clients_usecase.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/clients/widget/client_profile_dialog.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/users/presentation/create_user_page.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ClientController extends GetxController {
  final ClientsUsecase _clientUsecase;
  final UsersUsecase _usersUsecase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  Rx<Client>? client;
  RxBool isFetchingClient = false.obs;
  RxBool isEditAddress = false.obs;
  RxBool isEditBasic = false.obs;
  RxBool isEditContact = false.obs;
  RxBool isEditOther = false.obs;

  RxList<Account> accounts = <Account>[].obs;
  RxBool isFetchingAccounts = false.obs;
  RxInt totalPages = 0.obs;
  RxInt currentPage = 0.obs;
  RxInt limit = 10.obs;

  RxString id = ''.obs;
  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> genderState = TextFieldState().obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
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
  Rx<TextFieldState> agentState = TextFieldState().obs;
  Rx<TextFieldState> croState = TextFieldState().obs;
  Rx<TextFieldState> referredByState = TextFieldState().obs;

  RxBool isPrimary = false.obs;
  RxBool isWhatsApp = false.obs;
  RxBool isUpdatingClient = false.obs;
  RxBool isActivatingOrDeactivating = false.obs;

  Rx<AccountType>? selectedAccountType;
  Rx<FilterUserData>? selectedAgent;
  Rx<FilterUserData>? referredBy;
  Rx<FilterUserData>? selectedCro;

  // User Info
  RxBool isUpdatingUserDetails = false.obs;

  Rx<PlatformFile>? selectedFile;
  RxBool isUpdatingProfile = false.obs;
  RxBool isProfileHovered = false.obs;

  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  ClientController(
    this._clientUsecase,
    this._dashboardController,
    this._usersUsecase,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();
    Uri currentRoute = Uri.parse(_dashboardController.currentRoute.toString());
    id.value = currentRoute.pathSegments.last;

    countryCodeState.value.controller.text = '91';

    getClientFromId();
  }

  void getClientFromId() async {
    if (isFetchingClient.value) return;

    getAccountsOfClient();
    isFetchingClient.value = true;

    final DataResponse<Client> response =
        await _clientUsecase.getClientDetailsById(id.value);

    if (response.status.isNotSuccess) {
      isFetchingClient.value = false;
      return Get.context?.showError('Client', message: response.message);
    }

    setClient(response.data);
  }

  void getAccountsOfClient() async {
    if (isFetchingAccounts.value) return;

    isFetchingAccounts.value = true;

    final DataResponse<Accounts> response =
        await _clientUsecase.getAccountsOfClient(id.value);

    if (response.status.isNotSuccess) {
      isFetchingAccounts.value = false;
      return Get.context?.showError('Account', message: response.message);
    }

    setAccounts(response.data);
    isFetchingAccounts.value = false;
  }

  // Validation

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

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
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

  bool get _isCountryValid {
    if (countryState.text.isEmpty) {
      countryState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryState.clearError();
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

  bool get _isDistrictValid {
    if (districtState.text.isEmpty) {
      districtState.error(TrConstants.districtCannotBeEmpty.tr);
      return false;
    }
    districtState.clearError();
    return true;
  }

  bool get _isGenderValid {
    if (genderState.text.isEmpty) {
      genderState.error(TrConstants.descriptionCannotBeEmpty.tr);
      return false;
    }

    genderState.clearError();
    return true;
  }

  bool get _isClientBasicDetailValid => _isNameValid && _isGenderValid;

  bool get _isClientContactDetailValid =>
      _isEmailValid && _isCountryCodeValid && _isPhoneNumberValid;

  bool get _isClientAddressInfoValid =>
      _isDoorNoValid &&
      _isCountryValid &&
      _isStateValid &&
      _isDistrictValid &&
      _isPincodeValid;

  /// OnChange Dropdown or Switch

  void onCountryCodeChange(String? code) {
    isFetchingClient.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isFetchingClient.value = false;
  }

  void onChangeIsPrimary(bool? value) {
    isPrimary.value = value ?? false;
  }

  void onChangeIsWhatsApp(bool? value) {
    isWhatsApp.value = value ?? false;
  }

  void onSelectAccountType(String? value) {
    if (value == null) return;

    AccountType? type = value.toAccountType();

    if (type == null) return;

    if (selectedAccountType == null) {
      selectedAccountType = type.obs;
      return;
    }

    selectedAccountType!.value = type;
  }

  void onCountryChange(Country? country) {
    if (country == null) return;

    countryState.value.controller.text = country.name ?? '';
    _eventService.addEventWithData(AppEvents.getStatesOfCountry, country.name);

    isFetchingClient.value = true;
    if (selectedCountry == null) {
      selectedCountry = country.obs;
      isFetchingClient.value = false;
      return;
    }

    selectedCountry!.value = country;
    isFetchingClient.value = false;
  }

  void onStateChange(State? state) {
    if (state == null) return;

    isFetchingClient.value = true;
    stateState.value.controller.text = state.name ?? '';
    _eventService.addEventWithData(AppEvents.getDistrictsState, state.name);

    if (selectedState == null) {
      selectedState = state.obs;
      isFetchingClient.value = false;
      return;
    }

    selectedState!.value = state;
    isFetchingClient.value = false;
  }

  void onDistrictChange(District? district) {
    if (district == null) return;

    isFetchingClient.value = true;
    districtState.value.controller.text = district.name ?? '';
    if (selectedDistrict == null) {
      selectedDistrict = district.obs;
      isFetchingClient.value = false;
      return;
    }

    selectedDistrict!.value = district;
    isFetchingClient.value = false;
  }

  void onSelectGender(String? value) {
    genderState.value.controller.text = value ?? '';
  }

  void handleResponse(DataResponse response, {String? title}) {
    if (response.status.isNotSuccess) {
      isUpdatingClient(false);
      isActivatingOrDeactivating(false);
      isUpdatingUserDetails.value = false;

      return Get.context?.showError(title ?? (TrConstants.updateClient.tr),
          message: response.message ?? '');
    }

    Get.context?.showSuccess(response.message ?? '');
    isUpdatingClient(false);
    isActivatingOrDeactivating(false);
    isUpdatingUserDetails.value = false;
    getClientFromId();
    setClient(client!.value);
    isEditAddress.value = false;
    isEditBasic.value = false;
    isEditContact.value = false;
  }

  void onActivateDeactivate() async {
    if (client == null) return;

    if (isActivatingOrDeactivating.value) return;

    isActivatingOrDeactivating.value = true;

    final DataResponse response = client!.value.isActive == true
        ? await _clientUsecase.deactivateClient(client!.value.id)
        : await _clientUsecase.activateClient(client!.value.id);

    handleResponse(response,
        title: client!.value.isActive == true
            ? TrConstants.activateClient.tr
            : TrConstants.deactivateClient.tr);
  }

  void reset() {
    setClient(client?.value);
  }

  void setClient(Client? data) {
    if (data == null) return;

    nameState.value.controller.text = data.user?.name?.fullName ?? '';
    emailState.value.controller.text = data.user?.email ?? '';
    mobileNumberState.value.controller.text =
        data.user?.contactNumber?.number?.toString() ?? '';
    countryCodeState.value.controller.text =
        '+${data.user?.contactNumber?.countryCode?.toString() ?? ''}';
    doorNoState.value.controller.text = data.user?.address?.doorNo ?? '';
    floorState.value.controller.text = data.user?.address?.floor ?? '';
    landmarkState.value.controller.text = data.user?.address?.landMark ?? '';
    districtState.value.controller.text = data.user?.address?.district ?? '';
    stateState.value.controller.text = data.user?.address?.state ?? '';
    countryState.value.controller.text = data.user?.address?.country ?? '';
    pincodeState.value.controller.text =
        data.user?.address?.pincode.toString() ?? '';
    isPrimary.value = data.user?.contactNumber?.isPrimary ?? false;
    isWhatsApp.value = data.user?.contactNumber?.isWhatsApp ?? false;
    onSelectGender(data.user?.gender);
    onSelectAgent(data.agent?.toFilterUserData(), isInitial: true);
    onSelectCro(data.cro?.toFilterUserData(), isInitial: true);
    onSelectReferredBy(data.user?.referredBy?.toFilterUserData(),
        isInitial: true);

    if (client != null) {
      client!(data);
      isFetchingClient.value = false;
      return;
    }

    client = data.obs;
    isFetchingClient.value = false;
  }

  void editBasic() {
    isEditBasic.toggle();

    if (!isEditBasic.value) {
      clearBasicDetails();
      return reset();
    }

    if (isEditBasic.value) {
      isEditAddress.value = false;
      isEditContact.value = false;
    }
  }

  void setAccounts(Accounts? data) {
    if (data == null) return;

    accounts.value = data.accounts ?? [];
    totalPages.value = data.total ?? 0;
    currentPage.value = data.page ?? 0;
    limit.value = data.limit ?? 0;
  }

  void editContact() {
    isEditContact.toggle();
    if (!isEditContact.value) {
      clearContactDetails();
      return reset();
    }

    if (isEditContact.value) {
      isEditAddress.value = false;
      isEditBasic.value = false;
    }
  }

  void editOther() {
    isEditOther.toggle();
    if (!isEditOther.value) {
      clearOtherDetails();
      return reset();
    }

    if (isEditOther.value) {
      isEditAddress.value = false;
      isEditBasic.value = false;
      isEditContact.value = false;
    }
  }

  void editAddress() {
    isEditAddress.toggle();
    if (!isEditAddress.value) {
      clearAddressDetails();
      return reset();
    }

    if (isEditAddress.value) {
      isEditContact.value = false;
      isEditBasic.value = false;
    }
  }

  void updateClientBasicDetails() async {
    if (client == null || !_isClientBasicDetailValid) return;

    if (isUpdatingUserDetails.value) return;

    isUpdatingUserDetails.value = true;

    final DataResponse response = await _usersUsecase.updateUserBasicDetails(
      id: client!.value.id,
      gender: genderState.text,
      first: nameState.trimmed,
    );

    handleResponse(response);
  }

  void updateClientAddressDetails() async {
    if (client == null || !_isClientAddressInfoValid) return;

    if (isUpdatingUserDetails.value) return;

    isUpdatingUserDetails.value = true;

    final DataResponse response = await _usersUsecase.updateUserAddressInfo(
      id: client!.value.id,
      line1: addressLine1State.text,
      line2: addressLine2State.text,
      doorNo: doorNoState.text,
      floor: floorState.text,
      landMark: landmarkState.text,
      district: districtState.text,
      state: stateState.text,
      country: countryState.text,
      pincode: int.tryParse(pincodeState.text) ?? 0,
    );

    handleResponse(response);
  }

  void updateClientContactInfo() async {
    if (client == null || !_isClientContactDetailValid) return;

    if (isUpdatingUserDetails.value) return;

    isUpdatingUserDetails.value = true;

    final DataResponse response = await _usersUsecase.updateUserContactInfo(
      id: client!.value.id,
      email: emailState.text,
      countryCode: int.tryParse(countryCodeState.text) ?? 0,
      number: int.tryParse(mobileNumberState.text) ?? 0,
      isPrimary: isPrimary.value,
      isWhatsApp: isWhatsApp.value,
    );

    handleResponse(response);
  }

  void onTapAccount(String id) {
    Get.toNamed(
      '${AppRoutes.accounts}/$id',
      id: _dashboardController.id,
    );
  }

  void updateProfilePicture() async {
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
    Get.back();

    if (response.status.isNotSuccess) {
      isUpdatingProfile.value = false;
      return Get.context?.showError(
        TrConstants.updateProfilePicture.tr,
        message: response.message ?? '',
      );
    }

    getClientFromId();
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
          : Get.dialog(const ClientProfileDialog()).whenComplete(() {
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
    if (!isEditBasic.value) return;

    isProfileHovered.value = value;
  }

  void onSelectReferredBy(FilterUserData? user, {bool isInitial = false}) {
    if (user == null) return;

    isFetchingClient.value = true;
    referredByState.value.controller.text = user.name;
    if (referredBy == null) {
      referredBy = user.obs;
      isFetchingClient.value = false;
      if (!isInitial) updateReferedBy();
      return;
    }

    referredBy!.value = user;
    isFetchingClient.value = false;
    if (!isInitial) updateReferedBy();
  }

  void clearReferredBy() {
    isFetchingClient.value = true;
    referredBy = null;
    referredByState.clear();
    isFetchingClient.value = false;
    _eventService.addEventWithData(AppEvents.getUsers, {});
  }

  void onAddUser() {
    if (Get.context?.isMobile ?? false) {
      Get.toNamed(AppRoutes.createUser,
              id: _dashboardController.id, arguments: referredByState.text)
          ?.whenComplete(() => whenCompleteAddUser());
      return;
    }

    Get.dialog(const CreateUserDialog(), arguments: referredByState.text)
        .whenComplete(() => whenCompleteAddUser());
  }

  void whenCompleteAddUser() {
    _eventService.addEventWithData(AppEvents.getUsers, referredByState.text);
  }

  void onSelectCro(FilterUserData? employee, {bool isInitial = false}) {
    if (employee == null) return;

    if (selectedCro == null) {
      selectedCro = employee.obs;
      if (!isInitial) updateCro();
      return;
    }

    selectedCro!.value = employee;
    if (!isInitial) updateCro();
  }

  void onSelectAgent(FilterUserData? agent, {bool isInitial = false}) async {
    if (agent == null) return;

    if (selectedAgent == null) {
      selectedAgent = agent.obs;
      if (!isInitial) updateAgent();
      return;
    }

    selectedAgent!.value = agent;
    if (!isInitial) updateAgent();
  }

  void updateAgent() async {
    if (client == null || isUpdatingClient.value) return;

    isUpdatingClient.value = true;

    final response = await _clientUsecase.updateClient(
        id: client!.value.id, agent: selectedAgent?.value.id);

    handleResponse(response);
  }

  void updateReferedBy() async {
    if (client == null || referredBy == null || isUpdatingClient.value) return;

    isUpdatingClient.value = true;

    final response = await _usersUsecase.updateReferredBy(
        id: client!.value.id, referredBy: referredBy!.value.id);

    handleResponse(response);
  }

  void updateCro() async {
    if (client == null || isUpdatingClient.value) return;

    isUpdatingClient.value = true;

    final response = await _clientUsecase.updateClient(
        id: client!.value.id, cro: selectedCro?.value.id);

    handleResponse(response);
  }

  void clearBasicDetails() {
    nameState.clearError();
    genderState.clearError();
  }

  void clearContactDetails() {
    emailState.clearError();
    mobileNumberState.clearError();
    countryCodeState.value.controller.text = '91';
  }

  void clearOtherDetails() {
    agentState.clearError();
    croState.clearError();
    referredByState.clearError();
  }

  void clearAddressDetails() {
    doorNoState.clearError();
    floorState.clearError();
    addressLine1State.clearError();
    addressLine2State.clearError();
    landmarkState.clearError();
    countryState.clearError();
    stateState.clearError();
    districtState.clearError();
    pincodeState.clearError();
  }

  void onClearAgent() {
    agentState.clear();
    selectedAgent = null;
  }
}
