import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_status.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/task_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class SubTaskCard extends GetView<TaskController> {
  final Task task;
  final int index;

  const SubTaskCard({
    super.key,
    required this.task,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      TextFieldState statusState = TextFieldState();
      final status = task.status.toTaskStatus();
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
                      Text(task.taskId ?? ''),
                      8.hspace,
                      if (controller.selectedSubTaskForEdit.value == index)
                        Expanded(
                          child: LabeledTextField(
                            fieldHintText: TrConstants.subTaskHint.tr,
                            textFieldState: controller.subTaskNameState.value,
                            showLabelName: false,
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) =>
                                controller.updateSubTaskName(task.id),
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
                                  controller.updateSubTaskName(task.id),
                            ),
                          ),
                        )
                      else
                        Expanded(child: Text(task.name ?? '')),
                      8.hspace,
                      if (controller.hoveredIndex.value == index) ...[
                        IconButton(
                          onPressed: () =>
                              controller.onEditSubTask(index, task.name),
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
                          hint: TrConstants.taskStatus.tr,
                          requestFocusOnTap: false,
                          showLabelName: false,
                          items: TaskStatus.values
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
                              controller.onSelectSubTaskStatus(name, task.id),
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
