import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/mfa_info_layout.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/password_layout.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/profile_info_layout.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/version_info_layout.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';
import 'package:taxzilla_app/shared/presentation/widgets/verify_email_card.dart';

class ProfilePage extends GetView<ProfileController> {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Obx(
          () => controller.isFetchingUser.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : SingleChildScrollView(
                  padding: 16.allPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (controller.cognitoUser?.value.emailVerified ==
                          false) ...[
                        VerifyEmailCard(
                          onVerify: controller.sendVerificationCodeToEmail,
                        ),
                        16.vspace,
                      ],
                      const ProfileInfoLayout(),
                      16.vspace,
                      const MfaInfoLayout(),
                      16.vspace,
                      const PasswordLayout(),
                      16.vspace,
                      ErrorButton(
                        onPressed: controller.isSigningOut.value
                            ? null
                            : controller.onSignOut,
                        label: TrConstants.signOut.tr,
                      ),
                      16.vspace,
                      const VersionInfoLayout(),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
