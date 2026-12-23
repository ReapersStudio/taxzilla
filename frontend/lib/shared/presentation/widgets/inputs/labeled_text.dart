import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';

class LabeledText extends StatelessWidget {
  final String label;
  final String? text;

  const LabeledText({
    super.key,
    required this.label,
    this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Get.textTheme.labelLarge?.copyWith(
            color: Get.theme.hintColor,
          ),
        ),
        4.vspace,
        Text(text ?? '', style: Get.textTheme.bodyMedium),
      ],
    );
  }
}
