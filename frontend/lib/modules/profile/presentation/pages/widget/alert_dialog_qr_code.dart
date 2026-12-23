import 'package:extension_kit/extension_kit.dart' hide ThemeExtension;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/generate_otp.dart';
import 'package:taxzilla_app/modules/profile/presentation/pages/widget/qr_code.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:uicons/uicons.dart';

class AlertDialogQRCode extends GetView<ProfileController> {
  const AlertDialogQRCode({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Get.theme;

    return AlertDialog(
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            TrConstants.setUpMfa.tr,
            style: theme.textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          IconButton(
            onPressed: Get.back,
            icon: Icon(
              UIcons.regularRounded.cross,
              size: 16,
            ),
          )
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 600, minWidth: 360),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QrCodeLayout(
              qrSize: context.isDesktop ? 210 : 110,
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 460,
              ),
              child: const GenerateOtp(),
            ),
          ],
        ),
      ),
    );
  }
}
