import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/forgot_password_page_status.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/reset_password/password_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class ForgotPasswordController extends GetxController {
  final PasswordUsecase _passwordUsecase;

  RxBool passwordVisible = false.obs;
  RxBool confirmPasswordVisible = false.obs;
  Rx<TextFieldState> userNameState = TextFieldState().obs;
  Rx<TextFieldState> passwordState = TextFieldState().obs;
  Rx<TextFieldState> confirmPasswordState = TextFieldState().obs;
  Rx<TextFieldState> otpCodeState = TextFieldState().obs;
  RxBool isEmailAddress = false.obs;
  RxBool isEmailEmpty = false.obs;
  RxBool haveEmpty = false.obs;
  RxBool have8Letters = false.obs;
  RxBool haveLowercase = false.obs;
  RxBool haveUppercase = false.obs;
  RxBool haveNumber = false.obs;
  RxBool isOtpEmpty = false.obs;
  RxBool have6Digit = false.obs;
  RxBool showPasswordField = false.obs;

  Rx<TextFieldState> mobileNumberState = TextFieldState().obs;
  Rx<TextFieldState> countryCodeState = TextFieldState().obs;

  RxBool isForgotPasswordWithPhone = false.obs;
  RxBool isForgotPasswordProcessing = false.obs;
  RxBool isUpdatingPassword = false.obs;
  Rx<ForgotPasswordPageStatus> forgetPasswordPageStatus =
      ForgotPasswordPageStatus.input.obs;

  RxBool isInitializing = false.obs;

  Rx<ResetPasswordResult>? resetPasswordResult;

  String get phoneNumber => '${countryCodeState.text}${mobileNumberState.text}';

  ForgotPasswordController(this._passwordUsecase);

  @override
  void onInit() {
    super.onInit();

    countryCodeState.value.controller.text = '91';
  }

  void onBackFromConfirmationPage() {
    updateForgetPasswordPage(ForgotPasswordPageStatus.input);
    clear(clearAll: false);
  }

  void updateForgetPasswordPage(ForgotPasswordPageStatus page) {
    forgetPasswordPageStatus.value = page;
  }

  void updatePasswordVisible() {
    passwordVisible.value = !passwordVisible.value;
  }

  void updateConfirmPasswordVisible() {
    confirmPasswordVisible.value = !confirmPasswordVisible.value;
  }

  void onEmailChange(String value) {
    final String trimmedValue = value.trim();
    isEmailEmpty.value = trimmedValue.isNotEmpty;
    isEmailAddress.value = trimmedValue.isEmail;
    userNameState.value.controller.text = trimmedValue;
  }

  void onNewPasswordChange(String value) {
    final String trimmedValue = value.trim();
    haveEmpty.value = trimmedValue.isNotEmpty;
    have8Letters.value = trimmedValue.length >= 8;
    haveUppercase.value = trimmedValue.contains(RegExp(r'[A-Z]'));
    haveLowercase.value = trimmedValue.contains(RegExp(r'[a-z]'));
    haveNumber.value = trimmedValue.contains(RegExp(r'[0-9]'));
  }

  void onOtpChange(String value) {
    final String trimmedValue = value.trim();
    isOtpEmpty.value = trimmedValue.isNotEmpty;
    have6Digit.value = trimmedValue.length >= 6;
    showPasswordField.value = trimmedValue.length >= 6;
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

  bool get _isConfirmPasswordValid {
    if (passwordState.trimmed != confirmPasswordState.trimmed) {
      confirmPasswordState.error(TrConstants.passwordNotMatched.tr);

      return false;
    }

    confirmPasswordState.clearError();
    return true;
  }

  bool get _isOtpValid {
    if (!isOtpEmpty.value) {
      otpCodeState.error(TrConstants.otpCannotBeEmpty.tr);
      return false;
    }

    if (!have6Digit.value) {
      otpCodeState.error(TrConstants.must6CharError.tr);
      return false;
    }

    otpCodeState.clearError();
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

  void resendCode() {
    return onForgotPassword(isFromResend: true);
  }

  void onForgotPassword({bool isFromResend = false}) {
    if (isForgotPasswordProcessing.value) return;

    if (userNameState.text.isEmpty && mobileNumberState.text.isEmpty) {
      return Get.context?.showError('Please enter mail or mobile number.');
    }

    if (userNameState.text.isNotEmpty && mobileNumberState.text.isNotEmpty) {
      return Get.context?.showError(
          'Please enter mail or mobile number, don\'t enter both..');
    }

    if (userNameState.text.isEmpty && mobileNumberState.text.isNotEmpty) {
      if (!_isCountryCodeValid || !_isPhoneNumberValid) return;
      isForgotPasswordWithPhone.value = true;
      return forgotPassword(userName: phoneNumber, isFromResend: isFromResend);
    }

    isForgotPasswordWithPhone.value = false;
    return forgotPassword(
        userName: userNameState.value.controller.text,
        isFromResend: isFromResend);
  }

  void forgotPassword(
      {bool isFromResend = false, required String userName}) async {
    isForgotPasswordProcessing.value = true;

    final DataResponse<ResetPasswordResult> response =
        await _passwordUsecase.resetPassword(userName: userName);

    if (response.status.isNotSuccess) {
      isForgotPasswordProcessing.value = false;
      Get.context
          ?.showError('Forgot Password', message: response.message ?? '');
      return;
    }

    Get.context?.showSuccess(response.message ?? '');
    setResetPasswordResult(response.data);
    _handleResetPasswordResult(response.data, isFromResend: isFromResend);
  }

  void setResetPasswordResult(ResetPasswordResult? result) {
    if (result == null) return;

    if (resetPasswordResult == null) {
      resetPasswordResult = result.obs;
      return;
    }

    resetPasswordResult!.value = result;
  }

  Future<void> updatePassword() async {
    if (isUpdatingPassword.value ||
        !_isOtpValid ||
        !_isPasswordValid ||
        !_isConfirmPasswordValid) {
      return;
    }

    isUpdatingPassword.value = true;

    final DataResponse<ResetPasswordResult> response =
        await _passwordUsecase.confirmResetPassword(
      confirmationCode: otpCodeState.value.controller.text.trim(),
      newPassword: confirmPasswordState.value.controller.text.trim(),
      username: isForgotPasswordWithPhone.value
          ? phoneNumber
          : userNameState.value.controller.text,
    );

    if (response.status.isNotSuccess) {
      isUpdatingPassword.value = false;
      return Get.context
          ?.showError('Reset Password', message: response.message ?? '');
    }

    _handleResetPasswordResult(response.data);
  }

  void _handleResetPasswordResult(ResetPasswordResult? result,
      {bool isFromResend = false}) {
    isUpdatingPassword.value = false;
    isForgotPasswordProcessing.value = false;

    if (isFromResend) return;

    switch (result?.nextStep.updateStep) {
      case AuthResetPasswordStep.confirmResetPasswordWithCode:
        return updateForgetPasswordPage(
          ForgotPasswordPageStatus.confirmation,
        );

      case AuthResetPasswordStep.done:
        clear();
        return updateForgetPasswordPage(
          ForgotPasswordPageStatus.completed,
        );

      default:
        return;
    }
  }

  void clear({bool clearAll = true}) {
    if (clearAll) {
      userNameState.clear();
      mobileNumberState.clear();
      countryCodeState.value.controller.text = '91';
    }

    passwordState.clear();
    confirmPasswordState.clear();
    otpCodeState.clear();

    passwordVisible.value = false;
    confirmPasswordVisible.value = false;
    isEmailAddress.value = false;
    isEmailEmpty.value = false;
    haveEmpty.value = false;
    have8Letters.value = false;
    haveLowercase.value = false;
    haveUppercase.value = false;
    haveNumber.value = false;
    isOtpEmpty.value = false;
    have6Digit.value = false;
    showPasswordField.value = false;
    isForgotPasswordProcessing.value = false;
    isUpdatingPassword.value = false;
    forgetPasswordPageStatus.value = ForgotPasswordPageStatus.input;

    resetPasswordResult = null;
  }
}
