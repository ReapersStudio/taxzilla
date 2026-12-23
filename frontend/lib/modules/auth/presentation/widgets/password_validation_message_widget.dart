import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasswordValidationMessageWidget extends StatelessWidget {
  final String message;
  final bool isValid;
  const PasswordValidationMessageWidget({
    super.key,
    required this.message,
    required this.isValid,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: 8.horizontalPadding,
          child: CircleAvatar(
            backgroundColor: isValid
                ? Get.theme.colorScheme.primary
                : Get.theme.colorScheme.error,
            radius: 6,
          ),
        ),
        Expanded(
          child: Text(
            message,
            style: Get.theme.textTheme.bodyMedium,
          ),
        ),
      ],
    );
  }
}
