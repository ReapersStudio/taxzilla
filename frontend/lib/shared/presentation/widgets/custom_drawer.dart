import 'dart:math';

import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';

class CustomDrawer extends StatelessWidget {
  final Widget content;
  const CustomDrawer({
    super.key,
    required this.content,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 16.allPadding,
      child: Drawer(
        backgroundColor: Colors.transparent,
        width: min(AppSizes.drawer, context.width - 32),
        child: Card(
          margin: EdgeInsets.zero,
          child: SingleChildScrollView(
            padding: 16.allPadding,
            child: content,
          ),
        ),
      ),
    );
  }
}
