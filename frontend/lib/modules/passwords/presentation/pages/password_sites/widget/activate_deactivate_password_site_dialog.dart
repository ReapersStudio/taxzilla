import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/passwords/presentation/controllers/password_sites_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ActivateDeactivatePasswordSiteDialog
    extends GetView<PasswordSitesController> {
  final String name;
  final bool isActive;
  final Function() onConfirm;

  const ActivateDeactivatePasswordSiteDialog({
    super.key,
    required this.name,
    required this.isActive,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.world,
        title: TrConstants.areYouSure.tr,
        subTitle:
            'You want to ${isActive == true ? 'Deactivate' : 'Activate'} $name? ',
        buttonLabel: isActive == true ? 'Deactivate' : 'Activate',
        onPressed: onConfirm,
        isLoading: controller.isActivatingOrDeactivating.value,
        backButtonText: TrConstants.cancel,
        showErrorButton: isActive,
      ),
    );
  }
}
