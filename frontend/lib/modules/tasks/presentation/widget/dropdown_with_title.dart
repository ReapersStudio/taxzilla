import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';

class DropdownWithTitle extends StatelessWidget {
  final String title;
  final bool isLoading;
  final Widget dropdown;

  const DropdownWithTitle({
    super.key,
    required this.title,
    required this.dropdown,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Get.textTheme.labelLarge?.copyWith(
            color: Get.theme.hintColor,
          ),
        ),
        8.hspace,
        if (isLoading) const CircularProgressIndicator.adaptive(),
        dropdown,
      ],
    );
  }
}
