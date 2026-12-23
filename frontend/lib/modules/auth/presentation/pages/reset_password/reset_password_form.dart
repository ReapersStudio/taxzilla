import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/forgot_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/password_validation_message_widget.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/taxzilla_logo.dart';
import 'package:uicons/uicons.dart';

class ResetPasswordForm extends GetView<ForgotPasswordController> {
  const ResetPasswordForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: context.l.allPadding,
            child: Obx(
              () => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const TaxzillaTextLogo(),
                  context.l.vspace,
                  Text(
                    TrConstants.loginTitle.tr,
                    style: Get.textTheme.titleMedium?.copyWith(
                      color: AppColors.taxzillaSecondaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  context.xxl.vspace,
                  Text(
                    TrConstants.setNewPassword.tr,
                    style: Get.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  context.l.vspace,
                  LabeledTextField(
                    keyboardType: TextInputType.visiblePassword,
                    textFieldState: controller.passwordState.value,
                    fieldHintText: TrConstants.password.tr,
                    suffixIcon: IconButton(
                      onPressed: controller.updatePasswordVisible,
                      icon: controller.passwordVisible.value
                          ? Icon(
                              UIcons.regularStraight.eye,
                            )
                          : Icon(
                              UIcons.regularStraight.crossed_eye,
                            ),
                    ),
                    obscureText:
                        controller.passwordVisible.value != true ? true : false,
                    maxLines: 1,
                    onChanged: controller.onNewPasswordChange,
                    labelName: TrConstants.password.tr,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                  LabeledTextField(
                    keyboardType: TextInputType.visiblePassword,
                    textFieldState: controller.confirmPasswordState.value,
                    fieldHintText: TrConstants.confirmPassword.tr,
                    suffixIcon: IconButton(
                      onPressed: controller.updateConfirmPasswordVisible,
                      icon: controller.confirmPasswordVisible.value
                          ? Icon(
                              UIcons.regularStraight.eye,
                            )
                          : Icon(
                              UIcons.regularStraight.crossed_eye,
                            ),
                    ),
                    obscureText: controller.confirmPasswordVisible.value != true
                        ? true
                        : false,
                    maxLines: 1,
                    labelName: TrConstants.confirmPassword.tr,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                  Text(
                    TrConstants.sixDigitOtp.tr,
                    textAlign: TextAlign.center,
                    style: Get.textTheme.bodyLarge,
                  ),
                  16.vspace,
                  PinCodeTextField(
                    controller: controller.otpCodeState.value.controller,
                    autoDisposeControllers: false,
                    showCursor: false,
                    appContext: context,
                    length: 6,
                    keyboardType: TextInputType.number,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    pinTheme: PinTheme(
                      errorBorderColor:
                          controller.otpCodeState.value.errorText != null
                              ? Colors.red
                              : null,
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(5),
                      fieldHeight: 50,
                      fieldWidth: 40,
                      activeFillColor: Colors.white,
                      activeColor: AppColors.primaryColor,
                      selectedColor: AppColors.secondaryColor,
                      inactiveColor:
                          context.isDarkMode ? Colors.white : Colors.black,
                    ),
                    boxShadows: const <BoxShadow>[
                      BoxShadow(
                        offset: Offset(0, 1),
                        color: Colors.black12,
                        blurRadius: 10,
                      ),
                    ],
                    beforeTextPaste: (String? text) {
                      return true;
                    },
                    onChanged: controller.onOtpChange,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (value) => controller.updatePassword(),
                  ),
                  controller.otpCodeState.value.errorText != null
                      ? Text(
                          controller.otpCodeState.value.errorText!,
                          style: Get.textTheme.bodySmall!.copyWith(
                            color: Colors.red,
                          ),
                        )
                      : const SizedBox(),
                  context.m.vspace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      PrimaryButton(
                        onPressed: controller.updatePassword,
                        isLoading: controller.isUpdatingPassword.value,
                        label: TrConstants.updatePassword.tr,
                      ),
                    ],
                  ),
                  16.vspace,
                  Container(
                    height: 1,
                    color: Colors.grey,
                  ),
                  16.vspace,
                  Column(
                    children: <Widget>[
                      PasswordValidationMessageWidget(
                        message: TrConstants.passwordCannotBeEmpty.tr,
                        isValid: controller.haveEmpty.value,
                      ),
                      PasswordValidationMessageWidget(
                        message: TrConstants.minimum8CharError.tr,
                        isValid: controller.have8Letters.value,
                      ),
                      PasswordValidationMessageWidget(
                        message: TrConstants.oneUpperError.tr,
                        isValid: controller.haveUppercase.value,
                      ),
                      PasswordValidationMessageWidget(
                        message: TrConstants.oneLowerError.tr,
                        isValid: controller.haveLowercase.value,
                      ),
                      PasswordValidationMessageWidget(
                        message: TrConstants.oneNumberError.tr,
                        isValid: controller.haveNumber.value,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
