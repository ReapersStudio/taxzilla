import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/tas_alert_dialog_box.dart';
import 'package:uicons/uicons.dart';

class DeleteTaskStatusDialog extends GetView<ConfigsController> {
  final JobStatus status;

  const DeleteTaskStatusDialog({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => TasAlertDialogBox(
        icon: UIcons.regularRounded.trash,
        title: TrConstants.areYouSureToDelete.tr,
        subTitle:
            'You\'re about to delete the ${status.name}! Do double check, it won\'t be restored.',
        buttonLabel: TrConstants.delete.tr,
        isLoading: controller.isDeletingTaskStatus.value,
        onPressed: () => controller.deleteTaskStatus(status.id),
        backButtonText: TrConstants.cancel.tr,
        showErrorButton: false,
      ),
    );
  }
}
