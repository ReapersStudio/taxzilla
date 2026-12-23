import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSwitch extends StatelessWidget {
  final String labelText;
  final bool value;
  final Function(bool)? onChangedValue;
  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChangedValue,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(
        labelText,
        style: Get.textTheme.bodyMedium?.copyWith(
          color: onChangedValue == null ? Get.theme.disabledColor : null,
          fontWeight: FontWeight.w500,
        ),
      ),
      value: value,
      hoverColor: Colors.transparent,
      thumbColor: const WidgetStatePropertyAll(
        Colors.white,
      ),
      onChanged: onChangedValue,
    );
  }
}
