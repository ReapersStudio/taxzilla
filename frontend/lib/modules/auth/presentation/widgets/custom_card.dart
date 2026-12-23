import 'dart:math';

import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/widgets/auth_title.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';

class CustomCard extends StatelessWidget {
  final String title;
  final String continueLabel;
  final Widget child;
  final int count;
  final int selectedIndex;
  final bool isLoading;
  final void Function()? onBack;
  final void Function()? onContinue;

  const CustomCard({
    super.key,
    required this.title,
    required this.child,
    required this.selectedIndex,
    required this.continueLabel,
    required this.count,
    this.onBack,
    this.onContinue,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 720),
      decoration: BoxDecoration(
        borderRadius: 16.circularBorderRadius,
        color: AppColors.taxzillaPrimaryColor.withOpacity(0.15),
      ),
      padding: (24.0, 16.0).symmetricPadding,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AuthTitle(
            title: title,
            selectedIndex: selectedIndex,
            count: count,
          ),
          16.vspace,
          child,
          16.vspace,
          Row(
            children: [
              if (onBack != null) ...[
                Expanded(
                  child: SizedBox(
                    height: AppSizes.button,
                    width: context.width,
                    child: SecondaryButton(
                        label: TrConstants.back.tr, onPressed: onBack),
                  ),
                ),
                16.hspace,
              ],
              Expanded(
                child: SizedBox(
                  height: AppSizes.button,
                  width:
                      min(context.width, onBack != null ? context.width : 300),
                  child: PrimaryButton(
                    onPressed: onContinue,
                    isLoading: isLoading,
                    label: continueLabel,
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
