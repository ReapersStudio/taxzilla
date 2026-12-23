import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';

class DetailPageAppBar extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final TextStyle? textStyle;
  final bool? backButton;
  const DetailPageAppBar({
    super.key,
    this.title = 'Back',
    this.trailing,
    this.textStyle,
    TextStyle? style,
    this.backButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (backButton ?? true) const BackButton(),
        4.hspace,
        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: textStyle ??
                Get.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        if (trailing != null) trailing!
      ],
    );
  }
}
