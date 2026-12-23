import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';

class ServiceActionCard extends StatelessWidget {
  final Function() onApprove;
  final bool isApproving;
  final Function() onReject;
  final bool isRejecting;
  final bool showActionButtons;

  const ServiceActionCard({
    super.key,
    required this.isApproving,
    required this.isRejecting,
    required this.onApprove,
    required this.onReject,
    required this.showActionButtons,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 12.allPadding,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: Container(
              height: AppSizes.button,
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
                        'This service was not yet approved by Admin.',
                        style: Get.textTheme.titleMedium
                            ?.copyWith(color: Get.theme.colorScheme.onError),
                      ),
                    ),
                    16.hspace,
                  ],
                ),
              ),
            ),
          ),
          8.hspace,
          if (showActionButtons) ...[
            SecondaryButton(
              label: TrConstants.reject.tr,
              isLoading: isRejecting,
              onPressed: onReject,
            ),
            8.hspace,
            PrimaryButton(
              label: TrConstants.approve.tr,
              isLoading: isApproving,
              onPressed: onApprove,
            ),
          ]
        ],
      ),
    );
  }
}
