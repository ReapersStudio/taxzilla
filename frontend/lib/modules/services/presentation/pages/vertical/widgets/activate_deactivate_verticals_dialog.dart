import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/verticals_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ActivateDeactivateVeticalsDialog extends GetView<VerticalController> {
  final String name;
  final bool isActive;
  final void Function() onConfirm;

  const ActivateDeactivateVeticalsDialog({
    super.key,
    required this.name,
    required this.isActive,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.info,
        title: TrConstants.vertical.tr,
        subTitle:
            'Are you sure you want to ${isActive == true ? 'Deactivate' : 'Activate'} this \nVerticals: $name? ',
        buttonLabel: isActive ? 'Deactivate' : 'Activate',
        onPressed: onConfirm,
        isLoading: controller.isActivatingOrDeactivating.value,
        backButtonText: TrConstants.cancel.tr,
        showErrorButton: isActive,
      ),
    );
  }
}
