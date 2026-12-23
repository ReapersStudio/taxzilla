import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final int titleFlex;
  late final TextStyle? style;

  SectionTitle({
    super.key,
    required this.title,
    this.trailing,
    this.titleFlex = 1,
  }) {
    style = Get.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.bold,
    );
  }

  SectionTitle.small({
    super.key,
    required this.title,
    this.trailing,
    this.titleFlex = 1,
  }) {
    style = Get.textTheme.titleSmall;
  }

  SectionTitle.large({
    super.key,
    required this.title,
    this.trailing,
    this.titleFlex = 1,
  }) {
    style = Get.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        12.hspace,
        Expanded(
          flex: titleFlex,
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        12.hspace,
        if (trailing != null) trailing!
      ],
    );
  }
}
