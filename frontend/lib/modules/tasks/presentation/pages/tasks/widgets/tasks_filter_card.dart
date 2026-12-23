import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_multi_dropdown.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_header_type.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_status.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/tasks_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/filter_action_buttons.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:uicons/uicons.dart';

class TasksFilterCard extends GetView<TasksController> {
  final TaskHeaderType headerType;
  final PopoverController popoverController;

  const TasksFilterCard({
    super.key,
    required this.headerType,
    required this.popoverController,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: double.infinity,
          maxWidth: context.isDesktop ? context.width / 3 : context.width - 36,
        ),
        child: Card(
          elevation: 64,
          margin: 16.allPadding,
          child: Padding(
            padding: 16.allPadding,
            child: Obx(
              () => controller.isInitializing.value
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              TrConstants.filter.tr,
                              style: Get.textTheme.titleMedium,
                            ),
                            IconButton(
                              onPressed: controller.onPopOverClose,
                              icon: Icon(
                                UIcons.regularStraight.cross,
                                size: 16,
                              ),
                            ),
                          ],
                        ),
                        16.vspace,
                        if (headerType == TaskHeaderType.taskNo) ...[
                          LabeledTextField(
                            labelName: 'Task No',
                            fieldHintText: 'Task No',
                            textFieldState: controller.taskNoState.value,
                          ),
                          16.vspace,
                        ],
                        if (headerType == TaskHeaderType.date) ...[
                          LabeledTextField(
                            labelName: TrConstants.dueDate.tr,
                            fieldHintText: TrConstants.dueDate.tr,
                            textFieldState: controller.dueDateState.value,
                            onTap: controller.onSelectDueAtFilter,
                          ),
                          16.vspace,
                        ],
                        if (headerType == TaskHeaderType.taskStatus) ...[
                          LabeledDropdown(
                            hint: TrConstants.taskStatus.tr,
                            requestFocusOnTap: false,
                            items: TaskStatus.values
                                .map((e) => LabeledDropdownValue(
                                      id: e.name,
                                      name: e.name,
                                    ))
                                .toList(),
                            dropDownState: controller.taskStatusState.value,
                            selectedValue: controller.selectedTaskStatus == null
                                ? null
                                : LabeledDropdownValue(
                                    id: controller
                                        .selectedTaskStatus!.value.name,
                                    name: controller
                                        .selectedTaskStatus!.value.name,
                                  ),
                            onSelected: controller.onSelectTaskStatus,
                          ),
                          8.vspace,
                        ],
                        if (headerType == TaskHeaderType.assignedTo) ...[
                          EmployeesMultiDropdown(
                            labelName: TrConstants.assignedTo.tr,
                            hint: TrConstants.assignedTo.tr,
                            dropdownState: controller.assignedToState.value,
                            selectedValues: controller.assignedToFilteredData,
                            onSelected: controller.onSelectAssignedTo,
                          ),
                          16.vspace,
                        ],
                        if (headerType == TaskHeaderType.reportTo) ...[
                          EmployeesMultiDropdown(
                            labelName: TrConstants.reportTo.tr,
                            hint: TrConstants.reportTo.tr,
                            dropdownState: controller.reportToState.value,
                            selectedValues: controller.reportToFilteredData,
                            onSelected: controller.onSelectReportTo,
                          ),
                          16.vspace,
                        ],
                        FilterActionButtons(
                          onClearFilter: controller.onFilterClear,
                          onFilter: controller.onFilter,
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
