import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/forgot_password_page_status.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/forgot_password_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_title.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_header.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';

class PasswordResetCompletedPage extends GetView<ForgotPasswordController> {
  const PasswordResetCompletedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.isMobile
          ? Get.theme.scaffoldBackgroundColor
          : Get.theme.colorScheme.surface,
      body: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AuthHeader(),
            16.vspace,
            Padding(
              padding: context.l.allPadding,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  AuthTitle(
                    title: TrConstants.forgotPassword.tr,
                    selectedIndex: 2,
                    count: ForgotPasswordPageStatus.values.length,
                  ),
                  16.vspace,
                  NoContentMessage(
                    title: 'Password Reset Completed.',
                    message: 'Login with your new password to continue',
                    image: AppAssets.confirmed,
                    isSVG: true,
                    showBackButton: false,
                    svgColor: Get.theme.colorScheme.primary,
                    actionButtonName: TrConstants.login.tr,
                    onPressed: () => Get.toNamed(AppRoutes.login),
                  )
                ],
              ),
            ),
            24.vspace,
          ],
        ),
      ),
    );
  }
}
