import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class PasswordLayout extends GetView<ProfileController> {
  const PasswordLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingUser.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Section(
              title: TrConstants.password.tr,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  AppAssets.phoneLocked,
                  width: 64,
                  height: 64,
                ),
                16.vspace,
                Text(
                  'Update Password',
                  style: Get.theme.textTheme.titleMedium,
                ),
                8.vspace,
                Text(
                  'A strong password is your first line of defense. Update yours now to keep your account safe',
                  style: Get.theme.textTheme.labelMedium?.copyWith(
                    color: Get.theme.hintColor,
                  ),
                ),
                16.vspace,
                TextButton(
                  onPressed: controller.showPasswordDialog,
                  child: const Text('Update'),
                ),
              ],
            ),
    );
  }
}
