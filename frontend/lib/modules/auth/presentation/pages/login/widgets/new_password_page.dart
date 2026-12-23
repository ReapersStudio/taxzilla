import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/new_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_header.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/password_validation_message_widget.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class NewPasswordPage extends GetView<NewPasswordController> {
  const NewPasswordPage({super.key});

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
            AuthHeader(
              title: TrConstants.getStartedWithComma.tr,
              subTitle: TrConstants.welcomeToTaxzilla.tr,
            ),
            Container(
              constraints: const BoxConstraints(maxWidth: 600),
              padding: context.xl.allPadding,
              child: Obx(
                () => Column(
                  children: [
                    context.l.vspace,
                    LabeledTextField(
                      keyboardType: TextInputType.visiblePassword,
                      textFieldState: controller.passwordState.value,
                      fieldHintText: TrConstants.enterYourPassword.tr,
                      onChanged: controller.onPasswordChange,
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
                      labelName: TrConstants.password.tr,
                      textInputAction: TextInputAction.next,
                      maxLines: 1,
                    ),
                    16.vspace,
                    LabeledTextField(
                      keyboardType: TextInputType.visiblePassword,
                      textFieldState: controller.confirmPasswordState.value,
                      fieldHintText: TrConstants.enterConfirmPassword.tr,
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
                    ),
                    context.l.vspace,
                    SizedBox(
                      width: context.width,
                      child: PrimaryButton(
                        onPressed: controller.updatePassword,
                        isLoading: controller.isUpdatingPassword.value,
                        label: TrConstants.changePassword.tr,
                      ),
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
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
