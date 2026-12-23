import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/password_validation_message_widget.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class UpdatePasswordDialog extends GetView<ProfileController> {
  const UpdatePasswordDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.record_vinyl,
        title: 'Update Password',
        subTitle:
            'A strong password is your first line of defense. Update yours now to keep your account safe',
        buttonLabel: TrConstants.update.tr,
        onPressed: controller.updatePassword,
        showErrorButton: false,
        showBackButton: false,
        showPrimaryButton: false,
        isLoading: controller.isUpdatingPassword.value,
        backButtonText: TrConstants.cancel.tr,
        buttonColor: AppColors.errorColor,
        body: Column(
          children: [
            8.vspace,
            LabeledTextField(
              keyboardType: TextInputType.visiblePassword,
              textFieldState: controller.oldPasswordState.value,
              fieldHintText: TrConstants.oldPassword.tr,
              suffixIcon: IconButton(
                onPressed: controller.updateOldPasswordVisible,
                icon: controller.oldPasswordVisible.value
                    ? Icon(
                        UIcons.regularStraight.eye,
                      )
                    : Icon(
                        UIcons.regularStraight.crossed_eye,
                      ),
              ),
              obscureText:
                  controller.oldPasswordVisible.value != true ? true : false,
              maxLines: 1,
              labelName: TrConstants.oldPassword.tr,
              textInputAction: TextInputAction.next,
            ),
            16.vspace,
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
              obscureText:
                  controller.passwordVisible.value != true ? true : false,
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
              obscureText: controller.confirmPasswordVisible.value != true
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
            context.xl.vspace,
            if (controller.errorMessage.isNotEmpty) ...[
              Text(
                controller.errorMessage.value,
                style: Get.textTheme.labelSmall
                    ?.copyWith(color: AppColors.errorColor),
                textAlign: TextAlign.center,
              ),
              8.vspace,
            ],
            PrimaryButton(
              isLoading: controller.isUpdatingPassword.value,
              label: TrConstants.updatePassword.tr,
              onPressed: controller.updatePassword,
              width: context.width,
            ),
            16.vspace,
            SecondaryButton(
              label: TrConstants.cancel.tr,
              onPressed: Get.back,
              width: context.width,
            ),
          ],
        ),
      ),
    );
  }
}
