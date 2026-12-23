import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart' hide State;
import 'package:flutter/services.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/entity/cognito_user.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/fcm/fcm_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase.dart';
import 'package:taxzilla_app/modules/document/domain/resources/file_type.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/name.dart';
import 'package:taxzilla_app/modules/profile/domain/usecases/profile_usecase.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/alert_dialog_qr_code.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/email_verification_dialog.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/profile_preview_dialog.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/sign_out_confirmation_dialog.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/update_name_dialog.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/update_password_dialog.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/user.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';
import 'package:ui_kit/snack_bar/src/snack_bar_extension.dart';

class ProfileController extends GetxController {
  final AuthUsecase _authUsecase;
  final UsersUsecase _usersUseCase;
  final PasswordUsecase _passwordUsecase;
  final ProfileUsecase _profileUsecase;
  final FcmUsecase _fcmUsecase;
  final EventService _eventService;

  RxString appVersion = ''.obs;
  RxString buildNumber = ''.obs;

  Rx<TextFieldState> totpCodeState = TextFieldState().obs;

  RxBool isSigningOut = false.obs;

  RxString userId = ''.obs;
  Rx<CognitoUser>? cognitoUser;
  RxBool isFetchingCognitoUser = false.obs;

  Rx<User>? user;
  RxBool isFetchingUser = false.obs;

  List<MfaType> mfaTypes = MfaType.values;
  RxList<MfaType> enabledMfaTypes = <MfaType>[].obs;
  RxBool isFetchingMfaTypes = false.obs;

  RxBool isHoveredProfileCard = false.obs;
  RxBool isHoveredProfilePicture = false.obs;
  RxBool isUpdatingProfile = false.obs;
  Rx<PlatformFile>? selectedFile;

  RxString qrCode = ''.obs;
  RxBool isSettingUpTotp = false.obs;

  RxBool isVerifying = false.obs;

  RxBool showVerify = false.obs;

  RxBool showVerifyEmail = false.obs;

  RxBool isEdit = false.obs;

  Rx<TextFieldState> oldPasswordState = TextFieldState().obs;
  Rx<TextFieldState> passwordState = TextFieldState().obs;
  Rx<TextFieldState> confirmPasswordState = TextFieldState().obs;
  RxBool oldPasswordVisible = false.obs;
  RxBool passwordVisible = false.obs;
  RxBool confirmPasswordVisible = false.obs;
  RxBool haveEmpty = false.obs;
  RxBool have8Letters = false.obs;
  RxBool haveLowercase = false.obs;
  RxBool haveUppercase = false.obs;
  RxBool haveNumber = false.obs;

  RxString errorMessage = ''.obs;
  RxBool isUpdatingPassword = false.obs;

  bool get canSetupTotp => !enabledMfaTypes.any((e) => e == MfaType.totp);

  Rx<TextFieldState> nameState = TextFieldState().obs;
  Rx<TextFieldState> genderState = TextFieldState().obs;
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
  RxBool isUpdatingName = false.obs;
  RxBool isUpdatingUser = false.obs;

  Rx<AuthCodeDeliveryDetails>? codeDeliveryDetails;
  RxBool isSendingVerificationCode = false.obs;
  RxBool isVerifyingEmail = false.obs;
  Rx<TextFieldState> otpState = TextFieldState().obs;

  RxBool isRemovingFcm = false.obs;

  ProfileController(
    this._authUsecase,
    this._profileUsecase,
    this._usersUseCase,
    this._fcmUsecase,
    this._passwordUsecase,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    getCurrentVersion();
    getUserId();
    getCurrentUser();
    getMfaDetails();
  }

  void getCurrentVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    appVersion.value = packageInfo.version;
    buildNumber.value = packageInfo.buildNumber;
  }

  void getMfaDetails() async {
    if (isFetchingMfaTypes.value) return;

    isFetchingMfaTypes.value = true;

    DataResponse<UserMfaPreference> response =
        await _profileUsecase.getCurrentMFA();

    if (response.status.isNotSuccess) {
      isFetchingMfaTypes.value = false;
      return;
    }

    enabledMfaTypes.value = response.data!.enabled.toList();
    isFetchingMfaTypes.value = false;
  }

  void setUpTotp() async {
    if (isSettingUpTotp.value) return;

    isSettingUpTotp.value = true;

    final DataResponse<Uri> response = await _profileUsecase.setUpTotp();

    if (response.status.isNotSuccess) {
      isSettingUpTotp.value = false;
      return Get.context
          ?.showError('Setting up Totp', message: response.message);
    }

    qrCode.value = response.data.toString();
    isSettingUpTotp.value = false;
  }

  void onSetUpTotp() {
    setUpTotp();

    Get.dialog(const AlertDialogQRCode());
  }

  void onHoveredProfileCard(bool value) {
    isHoveredProfileCard.value = value;
  }

  void updateEmployeeProfilePicture() async {
    if (userId.value.isEmpty) {
      return Get.context?.showError('No User found');
    }

    if (isUpdatingProfile.value || selectedFile == null) return;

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
      id: userId.value,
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
    getCurrentUser();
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
          : Get.dialog(const ProfilePreviewDialog()).whenComplete(() {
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
    isHoveredProfilePicture.value = value;
  }

  void getUserId() async {
    final DataResponse<String> response = await _authUsecase.getUserId();

    userId.value = response.data ?? '';
    getCurrentUserById();
  }

  void getCurrentUser() async {
    if (isFetchingCognitoUser.value) return;

    isFetchingCognitoUser.value = true;

    final DataResponse<CognitoUser> response =
        await _authUsecase.getCognitoUser();

    if (response.status.isNotSuccess) {
      isFetchingCognitoUser.value = false;
      return Get.context?.showError(response.message);
    }

    setCognitoUser(response.data);
    isFetchingCognitoUser.value = false;
  }

  void setCognitoUser(CognitoUser? authUser) {
    if (authUser == null) return;

    if (cognitoUser == null) {
      cognitoUser = authUser.obs;
      return;
    }

    cognitoUser!.value = authUser;
  }

  void getCurrentUserById() async {
    if (isFetchingUser.value) return;

    isFetchingUser.value = true;

    final DataResponse<User> response =
        await _usersUseCase.getUserDetailsById(id: userId.value);

    if (response.status.isNotSuccess) {
      isFetchingUser.value = false;
      return Get.context?.showError(response.message);
    }

    setUser(response.data);
    isFetchingUser.value = false;
  }

  void setUser(User? data) {
    if (data == null) return;

    nameState.value.controller.text = data.name?.fullName ?? '';
    genderState.value.controller.text = data.gender ?? '';
    doorNoState.value.controller.text = data.address?.doorNo ?? '';
    floorState.value.controller.text = data.address?.floor ?? '';
    addressLine1State.value.controller.text = data.address?.line1 ?? '';
    addressLine2State.value.controller.text = data.address?.line2 ?? '';
    landmarkState.value.controller.text = data.address?.landMark ?? '';
    countryState.value.controller.text = data.address?.country ?? '';
    stateState.value.controller.text = data.address?.state ?? '';
    districtState.value.controller.text = data.address?.district ?? '';
    pincodeState.value.controller.text =
        data.address?.pincode?.toString() ?? '';
    setDOB(data.dob);

    if (user == null) {
      user = data.obs;
      return;
    }

    user!.value = data;
  }

  void selectDOB() async {
    final date = await selectDate(user?.value.dob, 'Date of Birth');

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

    isFetchingUser.value = true;
    countryState.value.controller.text = country.name ?? '';
    _eventService.addEventWithData(AppEvents.getStatesOfCountry, country.name);

    clearState();
    clearDistrict();

    if (selectedCountry == null) {
      isFetchingUser.value = false;
      selectedCountry = country.obs;
      return;
    }

    selectedCountry!.value = country;
    isFetchingUser.value = false;
  }

  void onStateChange(State? state) {
    if (state == null) return;

    isFetchingUser.value = true;
    stateState.value.controller.text = state.name ?? '';
    _eventService.addEventWithData(AppEvents.getDistrictsState, state.name);

    clearDistrict();

    if (selectedState == null) {
      selectedState = state.obs;
      isFetchingUser.value = false;
      return;
    }

    selectedState!.value = state;
    isFetchingUser.value = false;
  }

  void onDistrictChange(District? district) {
    if (district == null) return;

    isFetchingUser.value = true;
    districtState.value.controller.text = district.name ?? '';
    if (selectedDistrict == null) {
      selectedDistrict = district.obs;
      isFetchingUser.value = false;
      return;
    }

    selectedDistrict!.value = district;
    isFetchingUser.value = false;
  }

  void clearState() {
    selectedState = null;
    stateState.clear();
  }

  void clearDistrict() {
    selectedDistrict = null;
    districtState.clear();
  }

  void onSignOut() {
    Get.dialog(const SignOutConfirmationDialog());
  }

  void removeFCMToken() async {
    if (isRemovingFcm.value) return;
    isRemovingFcm.value = true;

    await _fcmUsecase.removeFcmToken();
    isRemovingFcm.value = false;
  }

  void signOut() async {
    if (isSigningOut.value) return;

    isSigningOut.value = true;

    removeFCMToken();
    final DataResponse<SignOutResult> result = await _authUsecase.signOut();

    if (result.status.isNotSuccess) {
      isSigningOut.value = false;
      return Get.context?.showError(result.message);
    }

    isSigningOut.value = false;
    Get.context?.showSuccess(result.message);
    return Get.offAllNamed(AppRoutes.login);
  }

  Future<void> updateMfaPreferences() async {
    final cognitoPlugin = Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);

    await cognitoPlugin.updateMfaPreference(
      sms: MfaPreference.enabled,
    );
  }

  void onTotpChange(String value) {
    showVerify.value = value.length == 6;
  }

  bool get _isTotpValid {
    if (totpCodeState.text.isEmpty) {
      totpCodeState.error(TrConstants.otpCannotBeEmpty.tr);
      return false;
    }

    if (totpCodeState.text.length < 6) {
      totpCodeState.error(TrConstants.must6CharError.tr);
      return false;
    }

    totpCodeState.clearError();
    return true;
  }

  void onVerify() async {
    if (isVerifying.value || !_isTotpValid) return;

    isVerifying.value = true;

    final response = await _profileUsecase.verifyTotp(totpCodeState.text);

    if (response.status.isNotSuccess) {
      isVerifying.value = false;

      return Get.context
          ?.showError('Verify Totp Code', message: response.message);
    }

    isVerifying.value = false;
    Get.context?.showSuccess(response.message);
    getMfaDetails();
  }

  void onOtpChange(String value) {
    showVerifyEmail.value = value.length == 6;
  }

  void sendVerificationCodeToEmail() async {
    if (isSendingVerificationCode.value) return;

    isSendingVerificationCode.value = true;

    final DataResponse<SendUserAttributeVerificationCodeResult> response =
        await _authUsecase.sendVerificationCode();

    if (response.status.isNotSuccess) {
      isSendingVerificationCode.value = false;
      return Get.context?.showError(response.message);
    }

    setCodeDeliveryDetails(response.data?.codeDeliveryDetails);
    isSendingVerificationCode.value = false;

    Get.context?.showInfo(
        'OTP Sent to ${response.data?.codeDeliveryDetails.destination} Successfully.');

    return Get.dialog(const EmailVerificationDialog());
  }

  void setCodeDeliveryDetails(AuthCodeDeliveryDetails? data) {
    if (data == null) return;

    if (codeDeliveryDetails == null) {
      codeDeliveryDetails = data.obs;
      return;
    }

    codeDeliveryDetails!.value = data;
  }

  bool get _isOtpValid {
    if (otpState.text.isEmpty) {
      otpState.error(TrConstants.otpCannotBeEmpty.tr);
      return false;
    }

    if (otpState.text.length < 6) {
      otpState.error(TrConstants.must6CharError.tr);
      return false;
    }
    otpState.clearError();

    return true;
  }

  void verifyEmail() async {
    if (isVerifyingEmail.value || !_isOtpValid) return;

    isVerifyingEmail.value = true;

    final DataResponse<ConfirmUserAttributeResult> response =
        await _authUsecase.verifyEmail(otpState.text);

    if (response.status.isNotSuccess) {
      isVerifyingEmail.value = false;
      return Get.context?.showError(response.message);
    }

    isVerifyingEmail.value = false;
    if (Get.isDialogOpen == true) {
      Get.back();
    }

    getCurrentUser();
    return Get.context?.showSuccess(response.message);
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

  bool get _isUpdateUserValid =>
      !isUpdatingUser.value &&
      _isNameValid &&
      _isGenderValid &&
      _isDoorNoValid &&
      _isAddressValid &&
      _isCountryValid &&
      _isStateValid &&
      _isDistrictValid &&
      _isPincodeValid;

  void editName() {
    nameState.value.controller.text = cognitoUser?.value.name ?? '';
    Get.dialog(const UpdateNameDialog());
  }

  void updateName() async {
    if (userId.value.isEmpty || !_isNameValid) return;

    if (isUpdatingName.value) return;

    isUpdatingName.value = true;

    final DataResponse response = await _usersUseCase.updateUserBasicDetails(
      id: userId.value,
      first: nameState.trimmed,
      gender: user!.value.gender!,
    );

    if (response.status.isNotSuccess) {
      isUpdatingName(false);

      return Get.context?.showError(response.message ?? '');
    }

    closeDialog();
    Get.context?.showSuccess(response.message ?? '');
    isUpdatingName(false);
    getCurrentUser();
  }

  void updateUser() async {
    if (userId.value.isEmpty) {
      return Get.context?.showError('User not found');
    }
    if (!_isUpdateUserValid) return;

    isUpdatingUser.value = true;

    final DataResponse response = await _usersUseCase.updateUser(
      id: userId.value,
      first: nameState.trimmed,
      gender: genderState.text,
      doorNo: doorNoState.trimmed,
      line1: addressLine1State.trimmed,
      line2: addressLine2State.text.isEmpty ? null : addressLine2State.trimmed,
      pincode: int.tryParse(pincodeState.trimmed)!,
      floor: floorState.text.isEmpty ? null : floorState.trimmed,
      landMark: landmarkState.text.isEmpty ? null : landmarkState.trimmed,
      dob: dob?.value,
      country: countryState.trimmed,
      district: districtState.trimmed,
      state: stateState.trimmed,
    );

    if (response.status.isNotSuccess) {
      isUpdatingUser.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    clear();
    Get.context?.showSuccess(response.message ?? '');
    isUpdatingUser.value = false;
    getCurrentUser();
    getCurrentUserById();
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

  void closeDialog() {
    if (Get.isDialogOpen == true) Get.back();
  }

  void onEdit() {
    if (isEdit.value) {
      setUser(user?.value);
    }

    isEdit.value = !isEdit.value;
  }

  void updateOldPasswordVisible() {
    oldPasswordVisible.value = !oldPasswordVisible.value;
  }

  void updatePasswordVisible() {
    passwordVisible.value = !passwordVisible.value;
  }

  void updateConfirmPasswordVisible() {
    confirmPasswordVisible.value = !confirmPasswordVisible.value;
  }

  void showPasswordDialog() {
    Get.dialog(const UpdatePasswordDialog()).whenComplete(clearPassword);
  }

  void onNewPasswordChange(String value) {
    final String trimmedValue = value.trim();
    haveEmpty.value = trimmedValue.isNotEmpty;
    have8Letters.value = trimmedValue.length >= 8;
    haveUppercase.value = trimmedValue.contains(RegExp(r'[A-Z]'));
    haveLowercase.value = trimmedValue.contains(RegExp(r'[a-z]'));
    haveNumber.value = trimmedValue.contains(RegExp(r'[0-9]'));
  }

  bool get _isPasswordValid {
    if (oldPasswordState.text.isEmpty) {
      oldPasswordState.error(TrConstants.oldPasswordCannotBeEmpty.tr);
      return false;
    }

    if (!haveEmpty.value) {
      passwordState.error(TrConstants.passwordCannotBeEmpty.tr);
      return false;
    }

    if (!have8Letters.value) {
      passwordState.error(TrConstants.minimum8CharError.tr);
      return false;
    }

    if (!haveUppercase.value) {
      passwordState.error(TrConstants.oneUpperError.tr);
      return false;
    }

    if (!haveLowercase.value) {
      passwordState.error(TrConstants.oneLowerError.tr);
      return false;
    }

    if (!haveNumber.value) {
      passwordState.error(TrConstants.oneNumberError.tr);
      return false;
    }

    passwordState.clearError();
    return true;
  }

  bool get _isConfirmPasswordValid {
    if (passwordState.trimmed != confirmPasswordState.trimmed) {
      confirmPasswordState.error(TrConstants.passwordNotMatched.tr);

      return false;
    }

    confirmPasswordState.clearError();
    return true;
  }

  void updatePassword() async {
    if (isUpdatingPassword.value) return;

    if (!_isPasswordValid || !_isConfirmPasswordValid) return;

    isUpdatingPassword.value = true;

    final DataResponse<UpdatePasswordResult> response =
        await _passwordUsecase.updatePassword(
      oldPassword: oldPasswordState.trimmed,
      newPassword: confirmPasswordState.trimmed,
    );

    isUpdatingPassword.value = false;

    if (response.status.isNotSuccess) {
      errorMessage.value = response.message ?? 'Try again!';
      return;
    }

    if (Get.isDialogOpen == true) Get.back();
    clearPassword();
    return Get.context?.showSuccessSideSnackBar(response.message ?? '');
  }

  void clearPassword() {
    passwordState.clear();
    confirmPasswordState.clear();
    oldPasswordState.clear();

    isUpdatingPassword.value = false;
    passwordVisible.value = false;
    confirmPasswordVisible.value = false;
    oldPasswordVisible.value = false;
    haveEmpty.value = false;
    have8Letters.value = false;
    haveLowercase.value = false;
    haveUppercase.value = false;
    haveNumber.value = false;

    errorMessage.value = '';
  }

  void clear() {
    nameState.clear();
    genderState.clear();
    doorNoState.clear();
    floorState.clear();
    addressLine1State.clear();
    addressLine2State.clear();
    landmarkState.clear();
    countryState.clear();
    stateState.clear();
    districtState.clear();
    pincodeState.clear();
    dobState.clear();
    dob = null;

    isEdit.value = false;
    isUpdatingUser.value = false;
    isUpdatingName.value = false;
    isUpdatingProfile.value = false;
    isSendingVerificationCode.value = false;
    isVerifying.value = false;
    isVerifyingEmail.value = false;
    isSettingUpTotp.value = false;
  }
}
