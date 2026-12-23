import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/tasks/domain/resources/enum/task_status.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/task_detail/widget/documents_of_task.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/notes.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';
import 'package:uicons/uicons.dart';

class TaskBasicInfo extends GetView<TaskController> {
  const TaskBasicInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingTask.value
          ? const CircularProgressIndicator.adaptive()
          : SizedBox(
              height: context.height,
              width: context.width,
              child: SingleChildScrollView(
                padding: 16.allPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Expanded(
                            child: controller.isEditName.value
                                ? LabeledTextField(
                                    fieldHintText: TrConstants.name.tr,
                                    textFieldState: controller.nameState.value,
                                    showLabelName: false,
                                  )
                                : Text(
                                    controller.selectedTask?.value.name ?? '',
                                    style: Get.theme.textTheme.titleMedium,
                                  ),
                          ),
                          16.hspace,
                          if (controller.isEditName.value)
                            IconButton(
                              onPressed: controller.updateName,
                              icon: Icon(
                                UIcons.regularRounded.disk,
                              ),
                              iconSize: 16,
                            ),
                          8.hspace,
                          IconButton(
                            onPressed: controller.onEditName,
                            icon: Icon(
                              controller.isEditName.value
                                  ? UIcons.regularRounded.cross
                                  : UIcons.regularRounded.edit,
                            ),
                            iconSize: 16,
                          ),
                        ],
                      ),
                    ),
                    8.vspace,
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: LabeledTextField(
                            labelName: TrConstants.dueDate.tr,
                            fieldHintText: TrConstants.dueDate.tr,
                            textFieldState: controller.dueDateState.value,
                            readOnly: true,
                            prefixIcon: Icon(
                              UIcons.regularRounded.calendar,
                              size: 16,
                            ),
                            onTap: controller.pickDate,
                          ),
                        ),
                        8.hspace,
                        Expanded(
                          child: LabeledDropdown(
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
                        ),
                      ],
                    ),
                    16.vspace,
                    EmployeesLabeledDropdown(
                      labelName: TrConstants.assignedTo.tr,
                      hint: TrConstants.assignedTo.tr,
                      dropdownState: controller.assignedToState.value,
                      selectedValue: controller.assignedEmployee?.value,
                      onSelected: controller.onSelectAssignedTo,
                    ),
                    16.vspace,
                    EmployeesLabeledDropdown(
                      labelName: TrConstants.reportTo.tr,
                      hint: TrConstants.reportTo.tr,
                      dropdownState: controller.reportingToState.value,
                      selectedValue: controller.reportingTo?.value,
                      onSelected: controller.onSelectReportTo,
                    ),
                    16.vspace,
                    // SectionTitle(
                    //   title: TrConstants.subTasks.tr,
                    //   trailing: IconButton(
                    //     onPressed: controller.addSubTask,
                    //     icon: Icon(UIcons.regularRounded.plus),
                    //     iconSize: 16,
                    //   ),
                    // ),
                    // 8.vspace,
                    // const CreateSubTaskLayout(),
                    // const SubTasksLayout(),
                    // 16.vspace,
                    SectionTitle(
                      title: TrConstants.documents.tr,
                      trailing: PrimaryButton.small(
                        label: TrConstants.upload.tr,
                        onPressed: controller.onUploadDocument,
                        isLoading: controller.isUploadingDocument.value,
                      ),
                    ),
                    8.vspace,
                    const DocumentsOfTask(),
                    if (context.isMobile)
                      SingleChildScrollView(
                        child: Notes(
                          title: TrConstants.taskNotes.tr,
                          noteState: controller.noteState.value,
                          notes: controller.notes,
                          isAddingNote: controller.isAddingNote.value,
                          onAddNote: controller.addNote,
                        ),
                      )
                  ],
                ),
              ),
            ),
    );
  }
}
