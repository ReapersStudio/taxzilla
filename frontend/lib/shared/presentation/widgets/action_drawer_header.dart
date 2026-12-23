import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ActionDrawerHeader extends StatelessWidget {
  final String title;
  final bool showCloseButton;
  final bool showBackButton;
  const ActionDrawerHeader({
    super.key,
    required this.title,
    this.showCloseButton = true,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBackButton) const BackButton(),
        Expanded(
          child: Text(
            title,
            style: Get.textTheme.titleMedium,
          ),
        ),
        if (showCloseButton) const CloseButton()
      ],
    );
  }
}
