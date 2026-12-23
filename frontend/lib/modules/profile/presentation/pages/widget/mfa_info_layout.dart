import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/mfa_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class MfaInfoLayout extends GetView<ProfileController> {
  const MfaInfoLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionTitle(
          title: TrConstants.multiFactorAuthentication.tr,
        ),
        8.vspace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: MfaCard(
                image: AppAssets.phoneLocked,
                title: TrConstants.otpAuthenticator.tr,
                description:
                    'Registering your Authenticator app will help secure your account from unauthorized access.',
                onSetUp: controller.onSetUpTotp,
              ),
            ),
            8.hspace,
            Expanded(
              child: MfaCard(
                image: AppAssets.openMail,
                title: TrConstants.smsBasedOtp.tr,
                description:
                    'Registering your mobile number for authentication will help secure your account from unauthorized access.',
                onSetUp: controller.onSetUpTotp,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
