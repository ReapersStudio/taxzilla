import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_half_yearly.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_quarter.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_year.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recurrence_frequency.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/week_of_month.dart';
import 'package:taxzilla_app/modules/tasks/presentation/controllers/create_task_controller.dart';
import 'package:taxzilla_app/modules/tasks/presentation/pages/create_task/widget/task_days_of_week_card.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class TaskProcessLayout extends GetView<CreateTaskController> {
  const TaskProcessLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      RecurrenceFrequency selectedRecurrenceFrequency =
          controller.processRecurrenceFrequency.value;

      return controller.isInitializing.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Section(
              title: TrConstants.dueAt.tr,
              children: [
                if (controller.selectedRepeatType.value == RepeatType.once) ...[
                  LabeledTextField(
                    readOnly: true,
                    labelName: TrConstants.dueAt.tr,
                    fieldHintText: TrConstants.dueAt.tr,
                    textFieldState: controller.processDayState.value,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    onTap: controller.selectProcessDay,
                  ),
                  16.vspace,
                ] else ...[
                  LabeledDropdown(
                    labelName: TrConstants.dueRecurrenceFrequency.tr,
                    dropDownState:
                        controller.processRecurrenceFrequencyState.value,
                    hint: TrConstants.selectDueRecurrenceFrequency.tr,
                    enableSearch: false,
                    requestFocusOnTap: false,
                    selectedValue: LabeledDropdownValue(
                      id: selectedRecurrenceFrequency.id,
                      name: selectedRecurrenceFrequency.name,
                    ),
                    items: RecurrenceFrequency.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    onSelected: controller.onSelectRecurrenceFrequency,
                  ),
                  16.vspace,
                  if (selectedRecurrenceFrequency.permissions.showInterval) ...[
                    LabeledTextField(
                      labelName: TrConstants.dueInterval.tr,
                      keyboardType: TextInputType.text,
                      fieldHintText: TrConstants.intervalHintText.tr,
                      textFieldState: controller.processIntervalState.value,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                    ),
                    16.vspace,
                  ],
                  if (selectedRecurrenceFrequency
                      .permissions.showDaysOfWeek) ...[
                    TaskDaysOfWeekCard(
                      onSelectWeekDay: controller.onSelectWeekDayInProcess,
                      selectedDays: controller.selectedProcessWeekDays,
                    ),
                    16.vspace,
                  ],
                  if (selectedRecurrenceFrequency
                      .permissions.showDayOfMonth) ...[
                    Visibility(
                      visible: selectedRecurrenceFrequency
                          .permissions.showDayOfMonth,
                      child: LabeledTextField(
                        labelName: TrConstants.dueDayOfMonth.tr,
                        keyboardType: TextInputType.text,
                        fieldHintText: TrConstants.enterDueDayOfMonth.tr,
                        textFieldState: controller.processDayOfMonthState.value,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        onChanged: (val) => controller.onChangedDayOfMonth(val,
                            isProcess: true),
                      ),
                    ),
                    16.vspace,
                  ],
                  if (selectedRecurrenceFrequency
                      .permissions.showWeekOfMonth) ...[
                    LabeledDropdown(
                      labelName: TrConstants.dueWeekOfMonth.tr,
                      onSelected: controller.onSelectProcessWeekOfMonth,
                      hint: TrConstants.enterDueWeekOfMonth.tr,
                      selectedValue: controller.processWeekOfMonth == null
                          ? null
                          : LabeledDropdownValue(
                              id: controller.processWeekOfMonth!.value.id,
                              name: controller.processWeekOfMonth!.value.name),
                      items: WeekOfMonth.values
                          .map((e) =>
                              LabeledDropdownValue(id: e.id, name: e.name))
                          .toList(),
                      dropDownState: controller.processWeekOfMonthState.value,
                    ),
                    16.vspace,
                  ],
                  if (selectedRecurrenceFrequency
                      .permissions.showDayOfYear) ...[
                    Visibility(
                      visible:
                          selectedRecurrenceFrequency.permissions.showDayOfYear,
                      child: LabeledTextField(
                        labelName: TrConstants.dueDayOfYear.tr,
                        keyboardType: TextInputType.text,
                        fieldHintText: TrConstants.enterDueDayOfYear.tr,
                        textFieldState: controller.processDayOfYearState.value,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        onChanged: (val) =>
                            controller.onChangedDayOfYear(val, isProcess: true),
                      ),
                    ),
                    16.vspace,
                  ],
                  if (selectedRecurrenceFrequency
                      .permissions.showMonthOfYear) ...[
                    LabeledDropdown(
                      labelName: TrConstants.dueMonthOfYear.tr,
                      onSelected: controller.onSelectProcessRecurMonthOfyear,
                      hint: TrConstants.selectDueMonthOfYear.tr,
                      selectedValue: controller.processMonthOfYear == null
                          ? null
                          : LabeledDropdownValue(
                              id: controller.processMonthOfYear!.value.id,
                              name: controller.processMonthOfYear!.value.name),
                      items: RecurMonthOfYear.values
                          .map((e) =>
                              LabeledDropdownValue(id: e.id, name: e.name))
                          .toList(),
                      dropDownState: controller.processMonthOfYearState.value,
                    ),
                    16.vspace,
                  ],
                  if (selectedRecurrenceFrequency
                      .permissions.showMonthOfHalfYearly) ...[
                    Visibility(
                      visible: selectedRecurrenceFrequency
                          .permissions.showMonthOfHalfYearly,
                      child: LabeledDropdown(
                        labelName: TrConstants.dueMonthOfHalfYearly.tr,
                        dropDownState:
                            controller.processMonthOfHalfYearlyState.value,
                        hint: TrConstants.selectDueMonthOfHalfYearly.tr,
                        selectedValue:
                            controller.processMonthOfHalfYearly == null
                                ? null
                                : LabeledDropdownValue(
                                    id: controller
                                        .processMonthOfHalfYearly!.value.id,
                                    name: controller
                                        .processMonthOfHalfYearly!.value.name),
                        onSelected: controller.onSelectProcessMonthOfHalfYearly,
                        items: RecurMonthOfHalfYearly.values
                            .map((e) =>
                                LabeledDropdownValue(id: e.id, name: e.name))
                            .toList(),
                      ),
                    ),
                    16.vspace,
                  ],
                  if (selectedRecurrenceFrequency
                      .permissions.showMonthOfQuarter) ...[
                    Visibility(
                      visible: selectedRecurrenceFrequency
                          .permissions.showMonthOfQuarter,
                      child: LabeledDropdown(
                          labelName: TrConstants.dueMonthOfQuarter.tr,
                          onSelected:
                              controller.onSelectProcessRecurMonthOfQuarter,
                          hint: TrConstants.selectDueMonthOfQuarter.tr,
                          selectedValue:
                              controller.processMonthOfQuarter == null
                                  ? null
                                  : LabeledDropdownValue(
                                      id: controller
                                          .processMonthOfQuarter!.value.id,
                                      name: controller
                                          .processMonthOfQuarter!.value.name),
                          items: RecurMonthOfQuarter.values
                              .map((e) =>
                                  LabeledDropdownValue(id: e.id, name: e.name))
                              .toList(),
                          dropDownState:
                              controller.processMonthOfQuarterState.value),
                    ),
                    16.vspace,
                  ],
                ],
              ],
            );
    });
  }
}
