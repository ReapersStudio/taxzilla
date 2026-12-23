import 'package:flutter/material.dart' hide Banner;
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/sign_in_status.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/sign_in_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/boarding/boarding_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/login_form.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/login/widgets/new_password_page.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/mfa/mfa_page.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class LoginPage extends GetView<SignInController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            if (constraints.maxWidth < AppSizes.mobileMaxWidth) {
              return const LoginForm();
            }
            return Obx(
              () => Row(
                children: <Widget>[
                  const Expanded(
                    flex: 13,
                    child: BoardingPage(),
                  ),
                  Expanded(
                    flex: 7,
                    child: currentSignInPage(controller.signInPage.value),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget currentSignInPage(SignInPage page) {
    switch (page) {
      case SignInPage.signInPage:
        return const LoginForm();
      case SignInPage.newPasswordPage:
        return const NewPasswordPage();
      case SignInPage.totp:
        return const MFAPage(
          totpMfa: true,
        );
      case SignInPage.mfaPage:
        return const MFAPage();
      default:
        return const LoginForm();
    }
  }
}
