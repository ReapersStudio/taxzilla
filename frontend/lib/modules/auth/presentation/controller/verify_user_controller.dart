import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/entity/cognito_user.dart';
import 'package:taxzilla_app/modules/auth/domain/usecases/auth/auth_usecase.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/auth_controller.dart';
import 'package:taxzilla_app/modules/home/domain/usecases/users_usecase.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class VerifyUserController extends GetxController {
  final AuthUsecase _authUseCase;
  final AuthController _authController;
  final UsersUsecase _usersUseCase;

  Rx<CognitoUser>? currentUser;
  RxBool isFetchingUser = false.obs;

  Rx<TextFieldState> emailState = TextFieldState().obs;
  Rx<TextFieldState> otpState = TextFieldState().obs;

  Rx<AuthCodeDeliveryDetails>? codeDeliveryDetails;
  RxBool isSendingVerificationCode = false.obs;
  RxBool isVerifyingEmail = false.obs;

  RxBool isUpdatingEmail = false.obs;

  VerifyUserController(
      this._authUseCase, this._authController, this._usersUseCase);

  @override
  void onInit() {
    super.onInit();

    getUserData();
    sendVerificationCodeToEmail();
  }

  Future<void> getUserData() async {
    if (isFetchingUser.value) return;

    isFetchingUser.value = true;

    final DataResponse<CognitoUser> response =
        await _authUseCase.getCognitoUser();

    if (response.status.isNotSuccess) {
      isFetchingUser.value = false;
      return Get.context?.showError(response.message ?? 'Try Again!');
    }

    setUser(response.data);
    isFetchingUser.value = false;
  }

  void setUser(CognitoUser? user) {
    if (user == null) return;

    if (currentUser == null) {
      currentUser = user.obs;
      return;
    }

    currentUser!.value = user;
  }

  Future<void> sendVerificationCodeToEmail() async {
    if (isSendingVerificationCode.value) return;

    isSendingVerificationCode.value = true;

    final DataResponse<SendUserAttributeVerificationCodeResult> response =
        await _authUseCase.sendVerificationCode();

    if (response.status.isNotSuccess) {
      isSendingVerificationCode.value = false;
      return Get.context?.showError(response.message);
    }

    emailState.value.controller.text = currentUser?.value.email ?? '';
    setCodeDeliveryDetails(response.data?.codeDeliveryDetails);
    isSendingVerificationCode.value = false;

    Get.context?.showInfo(TrConstants.verifyEmail.tr,
        message:
            'OTP Sent to ${response.data?.codeDeliveryDetails.destination} Successfully.');
  }

  void setCodeDeliveryDetails(AuthCodeDeliveryDetails? data) {
    if (data == null) return;

    if (codeDeliveryDetails == null) {
      codeDeliveryDetails = data.obs;
      return;
    }

    codeDeliveryDetails!.value = data;
  }

  bool get _isVerifyEmailOtpValid {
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
    if (isVerifyingEmail.value || !_isVerifyEmailOtpValid) return;

    isVerifyingEmail.value = true;

    final DataResponse<ConfirmUserAttributeResult> response =
        await _authUseCase.verifyEmail(otpState.text);

    if (response.status.isNotSuccess) {
      isVerifyingEmail.value = false;
      return Get.context?.showError(response.message);
    }

    await _authController.checkAuthState();
    clear();
    return Get.context?.showSuccess(response.message);
  }

  Future<void> updateEmail() async {
    if (isUpdatingEmail.value) return;
    isUpdatingEmail.value = true;

    final DataResponse<AuthUser> authUserResponse =
        await _authUseCase.getCurrentUser();

    if (authUserResponse.status.isNotSuccess ||
        authUserResponse.data?.username == null) {
      isVerifyingEmail.value = false;
      return Get.context?.showError(authUserResponse.message);
    }

    final DataResponse response = await _usersUseCase.updateUserContactInfo(
      email: emailState.text.trim(),
      id: authUserResponse.data!.username,
    );

    isUpdatingEmail.value = false;
    if (response.status.isNotSuccess) {
      isUpdatingEmail.value = false;
      return Get.context?.showError(response.message);
    }

    Get.context?.showSuccess(response.message);
    await getUserData();
    await sendVerificationCodeToEmail();
  }

  void clear() {
    isFetchingUser.value = false;
    isVerifyingEmail.value = false;
    isSendingVerificationCode.value = false;

    emailState.clear();
    otpState.clear();

    codeDeliveryDetails = null;
  }
}
