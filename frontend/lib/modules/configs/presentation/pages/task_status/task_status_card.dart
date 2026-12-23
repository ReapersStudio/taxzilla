import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class TaskStatusCard extends GetView<ConfigsController> {
  final int index;
  final JobStatus taskStatus;
  const TaskStatusCard({
    super.key,
    required this.index,
    required this.taskStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingConfigs.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Card(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (controller.isEditTaskStatus.value &&
                        controller.selectedTaskStatus?.value == index) ...[
                      LabeledTextField(
                        fieldHintText: TrConstants.name.tr,
                        labelName: TrConstants.name.tr,
                        textFieldState: controller.statusNameState.value,
                      ),
                      16.vspace,
                      LabeledTextField(
                        fieldHintText: TrConstants.color.tr,
                        labelName: TrConstants.color.tr,
                        textFieldState: controller.statusColorState.value,
                      ),
                      16.vspace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            height: AppSizes.smallButton,
                            child: OutlinedButton(
                              onPressed: controller.onCancelEditTaskStatus,
                              child: Text(TrConstants.cancel.tr),
                            ),
                          ),
                          16.hspace,
                          PrimaryButton.small(
                            label: TrConstants.update.tr,
                            onPressed: () =>
                                controller.updateTaskStatus(taskStatus.id),
                            isLoading: controller.isUpdatingTaskStatus.value,
                          )
                        ],
                      ),
                    ] else ...[
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            LabeledText(
                              label: TrConstants.name.tr,
                              text: taskStatus.name,
                            ),
                            16.hspace,
                            LabeledText(
                              label: TrConstants.color.tr,
                              text: taskStatus.color,
                            ),
                            16.hspace,
                            ActionChip(
                              onPressed: () {},
                              label: Text(taskStatus.name),
                              color: WidgetStatePropertyAll(
                                  Color(int.parse('0xFF${taskStatus.color}'))),
                            ),
                            16.vspace,
                            if (taskStatus.isMutable) ...[
                              IconButton(
                                onPressed: () =>
                                    controller.onDeleteTaskStatus(taskStatus),
                                icon: Icon(UIcons.regularRounded.trash),
                                iconSize: 16,
                              ),
                              16.hspace,
                              IconButton(
                                onPressed: () => controller.editTaskStatus(
                                    taskStatus, index),
                                icon: Icon(UIcons.regularRounded.edit),
                                iconSize: 16,
                              ),
                            ]
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
  }
}
