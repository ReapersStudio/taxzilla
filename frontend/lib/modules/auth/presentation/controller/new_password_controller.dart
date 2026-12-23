import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/sign_in/sign_in_usecase.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class NewPasswordController extends GetxController {
  final SignInController signInController;
  final SignInUsecase _signInUsecase;

  RxBool passwordVisible = false.obs;
  RxBool confirmPasswordVisible = false.obs;

  Rx<TextFieldState> passwordState = TextFieldState().obs;
  Rx<TextFieldState> confirmPasswordState = TextFieldState().obs;

  RxBool haveEmpty = false.obs;
  RxBool have8Letters = false.obs;
  RxBool haveLowercase = false.obs;
  RxBool haveUppercase = false.obs;
  RxBool haveNumber = false.obs;

  RxBool isUpdatingPassword = false.obs;

  NewPasswordController(
    this.signInController,
    this._signInUsecase,
  );

  void updatePasswordVisible() {
    passwordVisible.value = !passwordVisible.value;
  }

  void updateConfirmPasswordVisible() {
    confirmPasswordVisible.value = !confirmPasswordVisible.value;
  }

  void onPasswordChange(String value) {
    final String trimmedValue = value.trim();
    haveEmpty.value = trimmedValue.isNotEmpty;
    have8Letters.value = trimmedValue.length >= 8;
    haveUppercase.value = trimmedValue.contains(RegExp(r'[A-Z]'));
    haveLowercase.value = trimmedValue.contains(RegExp(r'[a-z]'));
    haveNumber.value = trimmedValue.contains(RegExp(r'[0-9]'));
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

  Future<void> updatePassword() async {
    if (isUpdatingPassword.value ||
        !_isPasswordValid ||
        !_isConfirmPasswordValid) {
      return;
    }

    isUpdatingPassword.value = true;

    final DataResponse<SignInResult> response =
        await _signInUsecase.confirmNewPassword(passwordState.text);

    if (response.status.isNotSuccess) {
      isUpdatingPassword.value = false;
      return Get.context
          ?.showError('Confirm New Password', message: response.message ?? '');
    }

    if (response.data == null) return;

    signInController.handleSignInResult(response.data!);
  }
}
