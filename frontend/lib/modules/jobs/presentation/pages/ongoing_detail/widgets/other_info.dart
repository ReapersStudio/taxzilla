import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';
import 'package:uicons/uicons.dart';

class OtherInfo extends GetView<OngoingTaskController> {
  const OtherInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingJob.value
          ? const Center(child: CircularProgressIndicator())
          : Section(
              title: 'Other Info',
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (controller.isEditOtherInfo.value)
                    IconButton(
                      onPressed: controller.updateOtherInfo,
                      icon: Icon(
                        UIcons.regularRounded.disk,
                      ),
                      iconSize: 16,
                    ),
                  8.hspace,
                  IconButton(
                    onPressed: controller.onEditOtherInfo,
                    icon: Icon(
                      controller.isEditOtherInfo.value
                          ? UIcons.regularRounded.cross
                          : UIcons.regularRounded.edit,
                    ),
                    iconSize: 16,
                  ),
                ],
              ),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (controller.isEditOtherInfo.value) ...[
                  LabeledTextField(
                    labelName: TrConstants.serviceFor.tr,
                    fieldHintText: TrConstants.serviceForHintText.tr,
                    textFieldState: controller.serviceForState.value,
                  ),
                  16.vspace,
                  LabeledTextField(
                    labelName: TrConstants.serviceRemark.tr,
                    fieldHintText: TrConstants.serviceRemarkHintText.tr,
                    textFieldState: controller.serviceRemarkState.value,
                  ),
                  16.vspace,
                  LabeledTextField(
                    labelName: TrConstants.periodRemark.tr,
                    fieldHintText: TrConstants.periodRemarkHintText.tr,
                    textFieldState: controller.periodRemarkState.value,
                  ),
                  16.vspace,
                ],
                if (controller.selectedJob?.value.serviceFor.isNotNullOrEmpty ??
                    false) ...[
                  LabeledText(
                    label: TrConstants.serviceFor.tr,
                    text: controller.selectedJob!.value.serviceFor ?? '',
                  ),
                  16.vspace,
                ],
                if (controller
                        .selectedJob?.value.serviceRemark.isNotNullOrEmpty ??
                    false) ...[
                  LabeledText(
                    label: TrConstants.serviceRemark.tr,
                    text: controller.selectedJob!.value.serviceRemark ?? '',
                  ),
                  16.vspace,
                ],
                if (controller
                        .selectedJob?.value.periodRemark.isNotNullOrEmpty ??
                    false) ...[
                  LabeledText(
                    label: TrConstants.periodRemark.tr,
                    text: controller.selectedJob!.value.periodRemark ?? '',
                  ),
                  16.vspace,
                ],
                LabeledTextField(
                  labelName: TrConstants.dueOrExpiryDate.tr,
                  fieldHintText: TrConstants.dueOrExpiryDate.tr,
                  textFieldState: controller.dueDateState.value,
                  readOnly: true,
                  prefixIcon: Icon(
                    UIcons.regularRounded.calendar,
                    size: 16,
                  ),
                  onTap: controller.pickDate,
                ),
                8.vspace,
              ],
            ),
    );
  }
}
