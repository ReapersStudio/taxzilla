import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class DeactivateReasonConfirmationDialog extends GetView<ReasonsController> {
  final String name;
  final Function() onDeactivate;

  const DeactivateReasonConfirmationDialog({
    super.key,
    required this.name,
    required this.onDeactivate,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.document,
        title: TrConstants.reason.tr,
        subTitle: 'Are you sure to Deactivate $name?',
        buttonLabel: TrConstants.deactivate.tr,
        onPressed: onDeactivate,
        isLoading: controller.isDeactivating.value,
        backButtonText: TrConstants.cancel.tr,
        buttonColor: AppColors.errorColor,
      ),
    );
  }
}
