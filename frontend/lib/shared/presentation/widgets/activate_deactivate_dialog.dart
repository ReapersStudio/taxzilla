import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class ActivateDeactivateDialog extends StatelessWidget {
  final String title;
  final String message;
  final String name;
  final String confirmButtonName;
  final bool isLoading;
  final Function() onConfirm;
  final Color? buttonColor;

  const ActivateDeactivateDialog({
    super.key,
    required this.title,
    required this.message,
    required this.name,
    required this.isLoading,
    required this.onConfirm,
    required this.confirmButtonName,
    this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message),
          Text(
            ' $name?',
            style: Get.theme.textTheme.titleMedium,
          ),
        ],
      ),
      actions: [
        PrimaryButton(
          label: confirmButtonName,
          onPressed: onConfirm,
        )
      ],
    );
  }
}
