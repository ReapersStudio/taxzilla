import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class CreateSubTaskLayoutForJob extends GetView<OngoingTaskController> {
  const CreateSubTaskLayoutForJob({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => !controller.showAddSubTask.value
          ? const SizedBox()
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LabeledTextField(
                  isRequired: true,
                  showLabelName: false,
                  fieldHintText: TrConstants.subTaskHint.tr,
                  textFieldState: controller.subTaskNameState.value,
                ),
                16.vspace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    PrimaryButton.small(
                      label: TrConstants.create.tr,
                      onPressed: controller.createSubTask,
                      isLoading: controller.isCreatingSubTask.value,
                    ),
                    16.hspace,
                    SecondaryButton.small(
                      label: TrConstants.cancel.tr,
                      onPressed: controller.clearSubTaskValues,
                    ),
                  ],
                ),
                16.vspace,
              ],
            ),
    );
  }
}
