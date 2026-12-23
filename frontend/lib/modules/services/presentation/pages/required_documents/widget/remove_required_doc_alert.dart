import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/required_docs_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class RemoveRequiredDocAlert extends GetView<RequiredDocsController> {
  final String name;
  final VoidCallback onDelete;

  const RemoveRequiredDocAlert({
    super.key,
    required this.name,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.trash,
        title: TrConstants.areYouSure.tr,
        subTitle: 'Remove $name from Required Documents?',
        buttonLabel: TrConstants.delete.tr,
        isLoading: controller.isRemoving.value,
        onPressed: onDelete,
        backButtonText: TrConstants.cancel.tr,
        buttonColor: AppColors.errorColor,
      ),
    );
  }
}
