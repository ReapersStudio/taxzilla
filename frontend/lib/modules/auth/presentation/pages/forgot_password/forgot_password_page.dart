import 'package:flutter/material.dart' hide Banner;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/forgot_password_page_status.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/forgot_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/forgot_password/widgets/forgot_password_confirmation_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/forgot_password/widgets/forgot_password_form.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/forgot_password/widgets/password_reset_completed.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class ForgotPasswordPage extends GetView<ForgotPasswordController> {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth < AppSizes.tabletMaxWidth) {
            return Obx(
              () => currentForgotPasswordPage(
                controller.forgetPasswordPageStatus.value,
              ),
            );
          }
          return Obx(
            () => currentForgotPasswordPage(
                controller.forgetPasswordPageStatus.value),
          );
        },
      ),
    );
  }
}

Widget currentForgotPasswordPage(ForgotPasswordPageStatus page) {
  switch (page) {
    case ForgotPasswordPageStatus.confirmation:
      return const ForgotPasswordConfirmationPage();
    case ForgotPasswordPageStatus.input:
      return const ForgotPasswordFormPage();
    case ForgotPasswordPageStatus.completed:
      return const PasswordResetCompletedPage();
  }
}
