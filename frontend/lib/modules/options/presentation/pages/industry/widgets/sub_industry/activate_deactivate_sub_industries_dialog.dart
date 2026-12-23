import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industry_detail_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class ActivateDeactivateSubIndustriesDialog
    extends GetView<IndustryDetailController> {
  final String name;
  final bool isActive;
  final Function() onConfirm;

  const ActivateDeactivateSubIndustriesDialog({
    super.key,
    required this.isActive,
    required this.name,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.info,
        title: TrConstants.subIndustry.tr,
        subTitle:
            'Are you sure you want to ${isActive == true ? 'Deactivate' : 'Activate'} this \nSub-Industry: $name? ',
        buttonLabel: isActive == true ? 'Deactivate' : 'Activate',
        onPressed: onConfirm,
        isLoading: controller.isActivatingOrDeactivating.value,
        backButtonText: TrConstants.cancel.tr,
        showErrorButton: isActive,
      ),
    );
  }
}
