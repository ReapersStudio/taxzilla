import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';

class TextWithTitle extends StatelessWidget {
  final String title;
  final String value;
  final IconData? icon;

  const TextWithTitle({
    super.key,
    required this.title,
    required this.value,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (icon != null) ...[
          Icon(icon),
          8.hspace,
        ],
        Text(
          title,
          style:
              Get.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        8.hspace,
        Text(value, style: Get.textTheme.bodyMedium),
      ],
    );
  }
}
