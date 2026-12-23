import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/forgot_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_title.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_header.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/password_validation_message_widget.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/theme_colors_extension.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class ForgotPasswordConfirmationPage extends GetView<ForgotPasswordController> {
  const ForgotPasswordConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.isMobile
          ? Get.theme.scaffoldBackgroundColor
          : Get.theme.colorScheme.surface,
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AuthHeader(),
            Container(
              constraints: const BoxConstraints(maxWidth: 600),
              padding: context.l.allPadding,
              child: Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget>[
                    AuthTitle(
                      title: TrConstants.forgotPassword.tr,
                      selectedIndex: 1,
                      count: 2,
                      showBackButton: true,
                      onBack: controller.onBackFromConfirmationPage,
                    ),
                    context.l.vspace,
                    Text(
                      '${TrConstants.ifYouVerified.tr} ${controller.resetPasswordResult?.value.nextStep.codeDeliveryDetails?.deliveryMedium.name}, then',
                      style: context.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    8.vspace,
                    Text(
                      TrConstants.enterCodeSentTo.tr,
                      style: context.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    8.vspace,
                    Text(
                      controller.resetPasswordResult?.value.nextStep
                              .codeDeliveryDetails?.destination ??
                          '',
                      style: context.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    context.l.vspace,
                    PinCodeTextField(
                      controller: controller.otpCodeState.value.controller,
                      autoDisposeControllers: false,
                      showCursor: true,
                      appContext: context,
                      length: 6,
                      enableActiveFill: true,
                      keyboardType: TextInputType.number,
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly
                      ],
                      backgroundColor: Colors.transparent,
                      textInputAction: TextInputAction.next,
                      cursorColor:
                          context.isDarkMode ? Colors.white : Colors.black,
                      pinTheme: PinTheme(
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(12),
                        borderWidth: 0,
                        activeBorderWidth: 0,
                        inactiveBorderWidth: 0,
                        errorBorderWidth: 1,
                        fieldWidth: 48,
                        fieldHeight: 48,
                        activeFillColor: Get.theme
                            .extension<AppThemeColors>()!
                            .otpPinFillColor,
                        inactiveFillColor: Get.theme
                            .extension<AppThemeColors>()!
                            .otpPinFillColor,
                        selectedFillColor: Get.theme
                            .extension<AppThemeColors>()!
                            .otpPinFillColor,
                        activeColor: Colors.transparent,
                        selectedColor: Colors.transparent,
                        inactiveColor: Colors.transparent,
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
                    ),
                    4.vspace,
                    controller.otpCodeState.value.errorText != null
                        ? Text(
                            controller.otpCodeState.value.errorText!,
                            style: context.textTheme.bodySmall!.copyWith(
                              color: Colors.red,
                            ),
                          )
                        : const SizedBox(),
                    4.vspace,
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: controller.resendCode,
                        child: controller.isForgotPasswordProcessing.value
                            ? const SizedBox(
                                height: 16,
                                width: 16,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                TrConstants.resendCode.tr,
                                style: context.textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                      ),
                    ),
                    if (controller.showPasswordField.value) ...[
                      8.vspace,
                      LabeledTextField(
                        keyboardType: TextInputType.visiblePassword,
                        textFieldState: controller.passwordState.value,
                        fieldHintText: TrConstants.password.tr,
                        onChanged: controller.onNewPasswordChange,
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
                        obscureText: controller.passwordVisible.value != true
                            ? true
                            : false,
                        maxLines: 1,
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
                        obscureText:
                            controller.confirmPasswordVisible.value != true
                                ? true
                                : false,
                        maxLines: 1,
                        labelName: TrConstants.confirmPassword.tr,
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (p0) => controller.updatePassword(),
                      ),
                      16.vspace,
                      Column(
                        children: <Widget>[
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
                    context.xl.vspace,
                    PrimaryButton(
                      isLoading: controller.isUpdatingPassword.value,
                      label: TrConstants.updatePassword.tr,
                      onPressed: controller.updatePassword,
                      width: context.width,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
