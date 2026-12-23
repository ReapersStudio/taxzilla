import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class LoginWithPasswordCard extends GetView<SignInController> {
  const LoginWithPasswordCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AutofillGroup(
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            16.vspace,
            LabeledTextField(
              autofillHints: const [AutofillHints.username],
              autoFocus: true,
              fieldHintText: 'Eg. example@gmail.com / +9189xxxxxx00',
              helperText: TrConstants.userNameHint.tr,
              keyboardType: TextInputType.emailAddress,
              labelName: TrConstants.emailOrPhone.tr,
              prefixIcon: Icon(
                UIcons.regularStraight.at,
                size: 16,
              ),
              obscureText: false,
              onChanged: controller.onEmailChange,
              textFieldState: controller.emailState.value,
              textInputAction: TextInputAction.next,
            ),
            16.vspace,
            LabeledTextField(
              autofillHints: const [AutofillHints.password],
              fieldHintText: TrConstants.enterYourPassword.tr,
              keyboardType: TextInputType.visiblePassword,
              labelName: TrConstants.password.tr,
              maxLines: 1,
              obscureText: controller.obscurePassword.value,
              onChanged: controller.onPasswordChange,
              onFieldSubmitted: (_) => controller.signIn(),
              prefixIcon: Icon(
                UIcons.regularStraight.key,
                size: 16,
              ),
              suffixIcon: IconButton(
                onPressed: controller.updatePasswordVisible,
                icon: Icon(
                  controller.obscurePassword.value
                      ? UIcons.regularStraight.crossed_eye
                      : UIcons.regularStraight.eye,
                  size: 16,
                ),
              ),
              textFieldState: controller.passwordState.value,
              textInputAction: TextInputAction.done,
            ),
            8.vspace,
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: controller.onForgotPassword,
                child: Text(
                  TrConstants.forgotPasswordWithQuestion.tr,
                  style: context.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ),
            16.vspace,
            SizedBox(
              width: context.width,
              child: PrimaryButton(
                onPressed: controller.signIn,
                isLoading: controller.isCheckingAuthState.value ||
                    controller.isSigningIn.value,
                label: TrConstants.login.tr,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
