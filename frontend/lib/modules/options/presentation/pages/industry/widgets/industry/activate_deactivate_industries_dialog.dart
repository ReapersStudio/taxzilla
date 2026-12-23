import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industries_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ActivateDeactivateIndustriesDialog extends GetView<IndustriesController> {
  final String name;
  final bool isActive;
  final Function() onConfirm;

  const ActivateDeactivateIndustriesDialog({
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
        title: TrConstants.industry.tr,
        subTitle:
            'Are you sure you want to ${isActive == true ? 'Deactivate' : 'Activate'} this \nIndustry: $name? ',
        buttonLabel: isActive ? 'Deactivate' : 'Activate',
        onPressed: onConfirm,
        isLoading: controller.isActivatingOrDeactivating.value,
        backButtonText: TrConstants.cancel.tr,
        showErrorButton: isActive,
      ),
    );
  }
}
