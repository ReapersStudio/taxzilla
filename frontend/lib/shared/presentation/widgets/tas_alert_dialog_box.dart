import 'dart:math';

import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/error_card.dart';

class TasAlertDialogBox extends StatelessWidget {
  final IconData icon;
  final Color? buttonColor;
  final String title;
  final String subTitle;
  final String buttonLabel;
  final void Function() onPressed;
  final String? name;
  final bool showErrorButton;
  final bool showPrimaryButton;
  final bool showBackButton;

  final bool isLoading;
  final String backButtonText;

  final Widget? body;
  final double width;
  final String? error;
  final Function()? onClearError;

  const TasAlertDialogBox({
    super.key,
    required this.icon,
    required this.title,
    required this.subTitle,
    required this.buttonLabel,
    required this.onPressed,
    required this.isLoading,
    required this.backButtonText,
    this.buttonColor,
    this.name,
    this.body,
    this.error,
    this.onClearError,
    this.showErrorButton = true,
    this.showBackButton = true,
    this.showPrimaryButton = true,
    this.width = 300,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: min(context.width - 32, width),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              8.vspace,
              CircleAvatar(
                backgroundColor: showErrorButton
                    ? Get.theme.colorScheme.error
                    : Get.theme.colorScheme.primary,
                radius: 36,
                child: Icon(
                  icon,
                  color: showErrorButton
                      ? Get.theme.colorScheme.onError
                      : Colors.black,
                ),
              ),
              16.vspace,
              Text(
                title,
                style: Get.textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              16.vspace,
              Text(
                subTitle,
                style: Get.theme.textTheme.labelMedium?.copyWith(
                  color: Get.theme.hintColor,
                ),
                textAlign: TextAlign.center,
              ),
              if (name != null)
                Text(
                  '$name?',
                  style: Get.theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
              16.vspace,
              if (body != null) ...[
                body!,
                16.vspace,
              ],
              if (error != null) ...[
                ErrorCard(
                  error: error!,
                  onClearError: onClearError,
                ),
                16.vspace,
              ],
              if (showPrimaryButton) ...[
                showErrorButton
                    ? ErrorButton(
                        onPressed: onPressed,
                        label: buttonLabel,
                        isLoading: isLoading,
                      )
                    : PrimaryButton(
                        label: buttonLabel,
                        onPressed: onPressed,
                        isLoading: isLoading,
                      ),
                8.vspace
              ],
              if (showBackButton)
                TextButton(
                  onPressed: Get.back,
                  child: Text(
                    backButtonText,
                    style: Get.theme.textTheme.titleSmall,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
