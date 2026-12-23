import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/route_manager.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class PrimaryButton extends StatelessWidget {
  final bool isLoading;

  final String label;

  final double? height;

  final double? width;

  final int borderRadius;

  final String? tooltip;

  final void Function()? onPressed;

  final IconData? icon;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = AppSizes.borderRadius,
    this.height = AppSizes.button,
    this.icon,
    this.tooltip,
    this.width,
  });

  const PrimaryButton.small({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = AppSizes.buttonBorderRadius,
    this.height = AppSizes.smallButton,
    this.icon,
    this.tooltip,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: FilledButton(
        onPressed: onPressed,
        style: Get.theme.filledButtonTheme.style?.copyWith(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: borderRadius.circularBorderRadius,
            ),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  color: Get.isDarkMode ? Colors.black : Colors.white,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(
                      icon,
                      size: 16,
                    ),
                    8.hspace,
                  ],
                  Text(
                    label,
                  ),
                ],
              ),
      ),
    );
  }
}
