import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class ErrorButton extends StatelessWidget {
  final bool isLoading;
  final String label;
  final double buttonSize;
  final int borderRadius;
  final String? tooltip;
  final void Function()? onPressed;

  const ErrorButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = AppSizes.borderRadius,
    this.buttonSize = AppSizes.button,
    this.tooltip,
  });

  const ErrorButton.small({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
    this.borderRadius = AppSizes.borderRadius,
    this.buttonSize = AppSizes.smallButton,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: buttonSize,
      child: OutlinedButton(
        onPressed: onPressed,
        style: Get.theme.outlinedButtonTheme.style?.copyWith(
          side: WidgetStatePropertyAll(
            BorderSide(
              color: Get.theme.colorScheme.error,
            ),
          ),
          overlayColor: WidgetStatePropertyAll(
            Get.theme.colorScheme.error,
          ),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: borderRadius.circularBorderRadius,
            ),
          ),
          foregroundColor:
              WidgetStateProperty.resolveWith((Set<WidgetState> states) {
            if (states.contains(WidgetState.hovered)) {
              return Get.theme.colorScheme.onError;
            }
            return Get.theme.colorScheme.error;
          }),
        ),
        child: isLoading
            ? SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  color: Get.theme.colorScheme.onError,
                ),
              )
            : Text(
                label,
                overflow: TextOverflow.ellipsis,
              ),
      ),
    );
  }
}
