import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/profile/presentation/controllers/profile_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class SignOutConfirmationDialog extends GetView<ProfileController> {
  const SignOutConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.sign_out_alt,
        title: TrConstants.areYouLeaving.tr,
        subTitle:
            'Need a break? Your work will be safe. Come back refreshed and ready to continue.',
        buttonLabel: TrConstants.yesSignOut.tr,
        isLoading: controller.isSigningOut.value,
        onPressed: controller.signOut,
        backButtonText: TrConstants.noIamStaying.tr,
      ),
    );
  }
}
