import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';

class VerifyEmailCard extends StatelessWidget {
  final Function() onVerify;

  const VerifyEmailCard({
    super.key,
    required this.onVerify,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 8.verticalPadding,
      child: Container(
        decoration: BoxDecoration(
          color: Get.theme.colorScheme.error,
          borderRadius: 8.allCircularBorderRadius,
        ),
        child: Padding(
          padding: 12.allPadding,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                AppAssets.overdue,
                fit: BoxFit.contain,
                height: 24,
                width: 24,
                colorFilter: ColorFilter.mode(
                    Get.theme.colorScheme.onError, BlendMode.srcIn),
              ),
              16.hspace,
              Expanded(
                child: Text(
                  TrConstants.verifyEmailToMoveForward.tr,
                  style: Get.textTheme.titleMedium
                      ?.copyWith(color: Get.theme.colorScheme.onError),
                ),
              ),
              16.hspace,
              SecondaryButton(
                label: TrConstants.verify.tr,
                onPressed: onVerify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
