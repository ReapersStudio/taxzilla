import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/login_type.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/login_option_card.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/login_with_otp_card.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/login_with_otp_confirm_card.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/login_with_password_card.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_header.dart';

class LoginForm extends GetView<SignInController> {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.isMobile
          ? Get.theme.scaffoldBackgroundColor
          : Get.theme.colorScheme.surface,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const AuthHeader(),
            Padding(
              padding: context.l.allPadding,
              child: AutofillGroup(
                child: Obx(
                  () => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      controller.loginType.value == LoginType.confirmOtp
                          ? const LoginWithOtpConfirmCard()
                          : LoginOptionCard(
                              loginType: controller.loginType.value,
                              onChanged: controller.onSelectLoginType,
                            ),
                      16.vspace,
                      if (controller.loginType.value == LoginType.password)
                        const LoginWithPasswordCard(),
                      if (controller.loginType.value == LoginType.otp)
                        const LoginWithOtpCard()
                    ],
                  ),
                ),
              ),
            ),
            16.vspace,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account? "),
                TextButton(
                  onPressed: () => Get.toNamed('/auth/signup'),
                  child: const Text('Sign Up'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
