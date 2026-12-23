import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCheckbox extends StatelessWidget {
  final String title;
  final bool checkboxValue;
  final bool enabled;
  final void Function(bool? value) onChanged;

  const CustomCheckbox({
    super.key,
    required this.title,
    required this.enabled,
    required this.checkboxValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: enabled ? () => onChanged(!checkboxValue) : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Get.theme.textTheme.bodyMedium
                  ?.copyWith(color: !enabled ? Get.theme.disabledColor : null),
            ),
            Checkbox(
              value: checkboxValue,
              onChanged: !enabled ? null : onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
