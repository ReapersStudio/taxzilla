import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/login_type.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/sign_in_status.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/sign_in/sign_in_usecase.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/auth_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/forgot_password_controller.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class SignInController extends GetxController {
  final AuthController _authController;
  final SignInUsecase _signInUsecase;
  final PasswordUsecase _passwordUsecase;
  final ForgotPasswordController _forgotPasswordController;

  RxBool isInitializing = false.obs;

  RxBool obscurePassword = true.obs;
  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> passwordState = TextFieldState().obs;
  Rx<TextFieldState> mfaOtpCodeState = TextFieldState().obs;
  Rx<TextFieldState> otpCodeState = TextFieldState().obs;
  Rx<TextFieldState> totpCodeState = TextFieldState().obs;
  RxBool isEmailAddress = false.obs;
  RxBool isEmailEmpty = false.obs;
  RxBool haveEmpty = false.obs;
  RxBool have8Letters = false.obs;
  RxBool haveLowercase = false.obs;
  RxBool haveUppercase = false.obs;
  RxBool haveNumber = false.obs;
  Map<String, dynamic> claims = <String, dynamic>{};

  RxBool isLoggingInWithOtp = false.obs;
  RxBool isSigningIn = false.obs;
  RxBool isCheckingAuthState = false.obs;

  RxBool isVerifyingOTP = false.obs;

  Rx<LoginType> loginType = LoginType.password.obs;

  Rx<SignInPage> signInPage = SignInPage.signInPage.obs;

  /// Login With OTP
  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;
  Rx<TextFieldState> userNameState = TextFieldState().obs;
  RxString destinationPhone = ''.obs;
  RxString destinationMail = ''.obs;

  String get phoneNumber => '${countryCodeState.text}${mobileNumberState.text}';

  SignInController(
    this._authController,
    this._signInUsecase,
    this._passwordUsecase,
    this._forgotPasswordController,
  ) {
    onCountryCodeChange('91');
    listenToAuthStatus();
  }

  void listenToAuthStatus() {
    _authController.isCheckingAuthState.listen((value) {
      isCheckingAuthState(value);
    });
  }

  void onForgotPassword() {
    _forgotPasswordController.onEmailChange(emailState.text);
    Get.toNamed(AppRoutes.forgotPassword);
  }

  void loginWithPassword() {
    loginType.value = LoginType.password;
  }

  void onSelectLoginType(Set<LoginType> value) {
    loginType.value = value.first;
  }

  void loginWithOtp() {
    loginType.value = LoginType.otp;
  }

  void loginWithOtpConfirmation() {
    loginType.value = LoginType.confirmOtp;
  }

  void updateSignPage(SignInPage page) {
    signInPage.value = page;
  }

  /// Update the visibility of text in password text field.
  void updatePasswordVisible() =>
      obscurePassword.value = !obscurePassword.value;

  void onEmailChange(String value) {
    final String trimmedValue = value.trim();
    isEmailEmpty.value = trimmedValue.isNotEmpty;
    isEmailAddress.value = trimmedValue.isEmail;
  }

  void onPasswordChange(String value) {
    final String trimmedValue = value.trim();
    haveEmpty.value = trimmedValue.isNotEmpty;
    have8Letters.value = trimmedValue.length >= 8;
    haveUppercase.value = trimmedValue.contains(RegExp(r'[A-Z]'));
    haveLowercase.value = trimmedValue.contains(RegExp(r'[a-z]'));
    haveNumber.value = trimmedValue.contains(RegExp(r'[0-9]'));
  }

  bool get isEmailValid {
    if (!isEmailEmpty.value) {
      emailState.error(TrConstants.emailCannotBeEmpty.tr);
      return false;
    }
    if (!isEmailAddress.value) {
      emailState.error(TrConstants.notValidEmail.tr);
      return false;
    }

    emailState.clearError();
    return true;
  }

  bool get _isPasswordValid {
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

  bool get _isMfaOtpValid {
    if (mfaOtpCodeState.text.isEmpty) {
      mfaOtpCodeState.error(TrConstants.otpCannotBeEmpty.tr);
      return false;
    }

    if (mfaOtpCodeState.text.length < 6) {
      mfaOtpCodeState.error(TrConstants.must6CharError.tr);
      return false;
    }

    mfaOtpCodeState.clearError();
    return true;
  }

  bool get _isOtpValid {
    if (otpCodeState.text.isEmpty) {
      otpCodeState.error(TrConstants.otpCannotBeEmpty.tr);
      return false;
    }

    if (otpCodeState.text.length < 6) {
      otpCodeState.error(TrConstants.must6CharError.tr);
      return false;
    }

    otpCodeState.clearError();
    return true;
  }

  bool get isTotpValid {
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

  Future<void> signIn({String? userName, String? pass}) async {
    if (userName == null || pass == null) {
      if (!_isPasswordValid || isSigningIn.value) return;
    }

    isSigningIn.value = true;

    String email = emailState.value.controller.text.trim();
    String password = passwordState.value.controller.text.trim();

    if (email.isPlainPhoneNumber) {
      email = '+91$email';
    }

    final DataResponse<SignInResult> signInResponse = await _signInUsecase
        .signIn(email: userName ?? email, password: pass ?? password);

    if (signInResponse.status.isNotSuccess) {
      isSigningIn.value = false;
      return Get.context?.showError(signInResponse.message);
    }

    handleSignInResult(signInResponse.data!);
  }

  void onMfaCodeChanged(String value) {
    if (value.isEmpty) {
      mfaOtpCodeState.clear();
      return;
    }

    mfaOtpCodeState.value.controller.text = value;
  }

  Future<void> verifyCode({bool isFromMFA = true}) async {
    if (isVerifyingOTP.value || !(isFromMFA ? _isMfaOtpValid : _isOtpValid)) {
      return;
    }

    isVerifyingOTP.value = true;

    final DataResponse<SignInResult> response =
        await _signInUsecase.confirmMfaCode(
      confirmationCode:
          isFromMFA ? mfaOtpCodeState.text.trim() : otpCodeState.text.trim(),
    );

    if (response.status.isNotSuccess) {
      isVerifyingOTP.value = false;
      isSigningIn.value = false;
      return Get.context?.showError(response.message);
    }

    handleSignInResult(response.data!);
    isVerifyingOTP.value = false;
  }

  Future<void> resendMfaCode({MfaType? type}) async {
    final DataResponse<SignInResult> response =
        await _signInUsecase.resendMfaCode(type ?? MfaType.sms);

    if (response.status.isNotSuccess) {
      isSigningIn.value = false;
      return Get.context?.showError(response.message);
    }

    handleSignInResult(response.data!);
  }

  Future<String> mfaQrCodeGenerate() async {
    final DataResponse<TotpSetupDetails> response =
        await _signInUsecase.mfaQrCodeGenerate();

    if (response.status.isNotSuccess) {
      isSigningIn.value = false;
      Get.context?.showError(response.message);
      return '';
    }

    return response.data!.sharedSecret;
  }

  Future<void> verifyTOTPCode(String totpCode) async {
    if (isVerifyingOTP.value) return;

    isVerifyingOTP(true);

    final DataResponse<SignInResult> response =
        await _signInUsecase.confirmMfaCode(confirmationCode: totpCode);

    isVerifyingOTP(false);
    if (response.status.isSuccess || response.data != null) {
      return handleSignInResult(response.data!);
    }

    Get.context?.showError('Verify TOTP', message: response.message);
  }

  Future<void> handleSignInResult(SignInResult result) async {
    isSigningIn.value = false;
    isLoggingInWithOtp.value = false;

    switch (result.nextStep.signInStep) {
      case AuthSignInStep.done:
        return _authController.checkAuthState(isFromSignIn: true);

      case AuthSignInStep.confirmSignInWithSmsMfaCode:
        safePrint('confirmSignInWithSmsMfaCode');
        final AuthCodeDeliveryDetails codeDeliveryDetails =
            result.nextStep.codeDeliveryDetails!;
        Get.context?.showInfo(
            'OTP Sent to ${codeDeliveryDetails.destination} ${codeDeliveryDetails.deliveryMedium} Successfully.');

        return Get.context?.isDesktop != true
            ? Get.offNamed(AppRoutes.mfa)
            : updateSignPage(SignInPage.mfaPage);

      case AuthSignInStep.resetPassword:
        return _handleResetPassword();

      case AuthSignInStep.confirmSignInWithNewPassword:
        return Get.context?.isDesktop != true
            ? Get.offNamed(AppRoutes.newPassword)
            : updateSignPage(SignInPage.newPasswordPage);

      case AuthSignInStep.continueSignInWithMfaSelection:
        _handleMFASelection(result);

      case AuthSignInStep.continueSignInWithTotpSetup:
        safePrint('continueSignInWithTotpSetup');
        break;

      case AuthSignInStep.confirmSignInWithTotpMfaCode:
        safePrint('confirmSignInWithTotpMfaCode');
        return Get.context?.isDesktop != true
            ? Get.offNamed(AppRoutes.totp)
            : updateSignPage(SignInPage.totp);

      case AuthSignInStep.confirmSignInWithCustomChallenge:
        safePrint('confirmSignInWithCustomChallenge');
        return loginWithOtpConfirmation();

      default:
        break;
    }
  }

  void _handleResetPassword() async {
    final response = await _passwordUsecase.resetPassword(
        userName: emailState.value.controller.text);

    if (response.status.isNotSuccess) {
      Get.context?.showInfo(response.message);
      return;
    }

    Get.context?.showInfo(response.message);
    Get.toNamed(AppRoutes.resetPassword,
        arguments: {'username': emailState.value.controller.text});
  }

  void _handleMFASelection(SignInResult result) async {
    resendMfaCode(type: MfaType.totp);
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
    isInitializing.value = true;
    countryCodeState.value.controller.text = code ?? '';
    isInitializing.value = false;
  }

  bool get _isCountryCodeValid {
    if (countryCodeState.text.isEmpty) {
      countryCodeState.error(TrConstants.countryCannotBeEmpty.tr);
      return false;
    }

    countryCodeState.clearError();
    return true;
  }

  void loginWithOTP() {
    if (isLoggingInWithOtp.value) return;

    if (userNameState.text.isEmpty && mobileNumberState.text.isEmpty) {
      return Get.context
          ?.showError('Please enter mail or mobile number to login');
    }

    if (userNameState.text.isNotEmpty && mobileNumberState.text.isNotEmpty) {
      return Get.context?.showError(
          'Please enter mail or mobile number to login, don\'t enter both..');
    }

    if (userNameState.text.isEmpty && mobileNumberState.text.isNotEmpty) {
      if (!_isCountryCodeValid || !_isPhoneNumberValid) return;

      return getOtp(phoneNumber);
    }

    return getOtp(userNameState.text.trim());
  }

  void setDestination(SignInResult? result) {
    if (result == null) return;

    final mail = result.nextStep.additionalInfo['email'];
    final phone = result.nextStep.additionalInfo['phone'];

    destinationPhone.value = phone ?? '';
    destinationMail.value = mail ?? '';
  }

  void getOtp(String userName) async {
    if (isLoggingInWithOtp.value) return;

    isLoggingInWithOtp.value = true;

    final DataResponse<SignInResult> signInResponse =
        await _signInUsecase.loginWithOtp(userName: userName);

    if (signInResponse.status.isNotSuccess) {
      isLoggingInWithOtp.value = false;
      return Get.context?.showError(signInResponse.message);
    }

    setDestination(signInResponse.data);
    handleSignInResult(signInResponse.data!);
  }
}
