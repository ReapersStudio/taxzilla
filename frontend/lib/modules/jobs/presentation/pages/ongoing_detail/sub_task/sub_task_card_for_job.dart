import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class SubTaskCardForJob extends GetView<OngoingTaskController> {
  final Job job;
  final int index;

  const SubTaskCardForJob({
    super.key,
    required this.job,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      TextFieldState statusState = TextFieldState();
      final status = controller.getSelectedStatus(job.status);
      statusState.controller.text = status?.name ?? '';

      return controller.isFetchingSubTasks.value
          ? const Center(child: CircularProgressIndicator())
          : Material(
              color: Colors.transparent,
              child: InkWell(
                onHover: (val) => controller.onHover(val, index),
                onTap: () {},
                child: Padding(
                  padding: 8.allPadding,
                  child: Row(
                    children: [
                      Text(job.jobId ?? ''),
                      8.hspace,
                      if (controller.selectedSubTaskForEdit.value == index)
                        Expanded(
                          child: LabeledTextField(
                            fieldHintText: TrConstants.subTaskHint.tr,
                            textFieldState: controller.subTaskNameState.value,
                            showLabelName: false,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) =>
                                controller.updateSubTaskName(job.id),
                            suffixIcon: IconButton(
                              icon: controller.isUpdatingSubTaskName.value
                                  ? const SizedBox(
                                      height: 16,
                                      width: 16,
                                      child: CircularProgressIndicator(),
                                    )
                                  : Icon(UIcons.regularRounded.disk),
                              iconSize: 16,
                              onPressed: () =>
                                  controller.updateSubTaskName(job.id),
                            ),
                          ),
                        )
                      else
                        Expanded(child: Text(job.name ?? '')),
                      8.hspace,
                      if (controller.hoveredIndex.value == index) ...[
                        IconButton(
                          onPressed: () =>
                              controller.onEditSubTask(index, job.name),
                          icon: Icon(
                            controller.selectedSubTaskForEdit.value == index
                                ? UIcons.regularRounded.cross
                                : UIcons.regularRounded.pencil,
                          ),
                          iconSize: 16,
                        ),
                      ],
                      Expanded(
                        child: LabeledDropdown(
                          hint: TrConstants.jobStatus.tr,
                          requestFocusOnTap: false,
                          showLabelName: false,
                          items: controller.jobStatusList
                              .map((e) => LabeledDropdownValue(
                                    id: e.name,
                                    name: e.name,
                                  ))
                              .toList(),
                          dropDownState: statusState,
                          selectedValue: status == null
                              ? null
                              : LabeledDropdownValue(
                                  id: status.name,
                                  name: status.name,
                                ),
                          onSelected: (name) =>
                              controller.onSelectSubTaskStatus(name, job.id),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
    });
  }
}
