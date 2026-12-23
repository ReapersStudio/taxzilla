import 'dart:math';

import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/auth_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';

class AccountStatusPage extends GetView<AuthController> {
  const AccountStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.isMobile
          ? Get.theme.scaffoldBackgroundColor
          : Get.theme.colorScheme.surface,
      body: Center(
        child: SingleChildScrollView(
          padding: 16.allPadding,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: min(context.width, 500),
            ),
            child: Obx(
              () => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  NoContentMessage(
                    title: controller.title.value,
                    message: controller.message.value,
                    image: AppAssets.waitingForApproval,
                    showBackButton: false,
                  ),
                  16.vspace,
                  Row(
                    children: [
                      Expanded(
                        child: SecondaryButton(
                          label: TrConstants.recheckStatus.tr,
                          onPressed: controller.refreshToken,
                          isLoading: controller.isRefreshing.value,
                        ),
                      ),
                      16.hspace,
                      Expanded(
                        child: ErrorButton(
                          onPressed: controller.signOut,
                          isLoading: controller.isSigningOut.value,
                          label: TrConstants.signOut.tr,
                        ),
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
