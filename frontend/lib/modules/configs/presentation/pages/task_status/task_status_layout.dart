import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/task_status/task_status_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/shrinkable_primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:uicons/uicons.dart';

class TaskStatusLayout extends GetView<ConfigsController> {
  const TaskStatusLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingConfigs.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Column(
              children: [
                SectionTitle(
                  title: 'Ongoing Job Status',
                  trailing: controller.showCreateTaskStatus.value
                      ? SizedBox(
                          height: AppSizes.smallButton,
                          child: OutlinedButton(
                            onPressed: controller.onCreateTaskStatus,
                            child: Text(TrConstants.cancel.tr),
                          ),
                        )
                      : ShrinkablePrimaryButton(
                          onPressed: controller.onCreateTaskStatus,
                          label: TrConstants.create.tr,
                          icon: UIcons.regularRounded.plus,
                        ),
                ),
                16.vspace,
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        16.vspace,
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (controller.taskStatuses.isNotNullOrEmpty())
                              Expanded(
                                flex: 7,
                                child: ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemCount: controller.taskStatuses.length,
                                  itemBuilder: (context, index) {
                                    return TaskStatusCard(
                                      index: index,
                                      taskStatus:
                                          controller.taskStatuses[index],
                                    );
                                  },
                                ),
                              ),
                            if (controller.showCreateTaskStatus.value)
                              Expanded(
                                flex: 3,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    LabeledTextField(
                                      fieldHintText: TrConstants.name.tr,
                                      labelName: TrConstants.name.tr,
                                      textFieldState:
                                          controller.statusNameState.value,
                                    ),
                                    16.vspace,
                                    LabeledTextField(
                                      fieldHintText: TrConstants.color.tr,
                                      labelName: TrConstants.color.tr,
                                      textFieldState:
                                          controller.statusColorState.value,
                                    ),
                                    16.vspace,
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: PrimaryButton.small(
                                        label: TrConstants.create.tr,
                                        isLoading: controller
                                            .isCreatingTaskStatus.value,
                                        onPressed: controller.createTaskStatus,
                                      ),
                                    ),
                                    16.vspace,
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
