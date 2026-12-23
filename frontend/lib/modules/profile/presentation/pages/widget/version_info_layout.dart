import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';

class VersionInfoLayout extends GetView<ProfileController> {
  const VersionInfoLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Center(
        child: Padding(
          padding: 8.allPadding,
          child: Text(
            'App Version: ${controller.appVersion}+${controller.buildNumber}',
            style: Get.theme.textTheme.titleMedium,
          ),
        ),
      ),
    );
  }
}
