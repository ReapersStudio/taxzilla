import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_half_yearly.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_quarter.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_year.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recurrence_frequency.dart';
import 'package:taxzilla_app/modules/services/domain/resources/week_of_month.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/days_of_week_card.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';

class ProcessLayout extends GetView<ServiceController> {
  const ProcessLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      RecurrenceFrequency? selectedRecurrenceFrequency =
          controller.processTextfields.value.recurrenceFrequency;
      WeekOfMonth? selectedWeekOfMonth =
          controller.processTextfields.value.weekOfMonth;

      return controller.isFetchingService.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Column(
              children: [
                LabeledDropdown(
                  labelName: TrConstants.dueRecurrenceFrequency.tr,
                  dropDownState: controller
                      .processTextfields.value.recurrenceFrequencyState,
                  hint: TrConstants.selectDueRecurrenceFrequency.tr,
                  enableSearch: false,
                  requestFocusOnTap: false,
                  selectedValue: selectedRecurrenceFrequency == null
                      ? null
                      : LabeledDropdownValue(
                          id: selectedRecurrenceFrequency.id,
                          name: selectedRecurrenceFrequency.name,
                        ),
                  items: RecurrenceFrequency.values
                      .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
                      .toList(),
                  onSelected: (id) =>
                      controller.onChangeProcessRecurrenceFrequency(id),
                ),
                16.vspace,
                if (selectedRecurrenceFrequency?.permissions.showInterval ==
                    true) ...[
                  LabeledTextField(
                    labelName: TrConstants.dueInterval.tr,
                    keyboardType: TextInputType.text,
                    fieldHintText: TrConstants.intervalHintText.tr,
                    textFieldState:
                        controller.processTextfields.value.intervalState,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                  ),
                  16.vspace,
                ],
                if (selectedRecurrenceFrequency?.permissions.showDaysOfWeek ==
                    true) ...[
                  DaysOfWeekCard(
                    onSelectWeekDay: (id) =>
                        controller.onSelectWeekDayInProcess(id),
                    selectedDays: controller.processTextfields.value.daysOfWeek,
                  ),
                  16.vspace,
                ],
                if (selectedRecurrenceFrequency?.permissions.showDayOfMonth ==
                    true) ...[
                  LabeledTextField(
                    labelName: TrConstants.dueDayOfMonth.tr,
                    keyboardType: TextInputType.text,
                    fieldHintText: TrConstants.enterDueDayOfMonth.tr,
                    textFieldState:
                        controller.processTextfields.value.dayOfMonthState,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    onChanged: (val) =>
                        controller.onChangedDayOfMonth(val, isProcess: true),
                  ),
                  16.vspace,
                ],
                if (selectedRecurrenceFrequency?.permissions.showWeekOfMonth ==
                    true) ...[
                  LabeledDropdown(
                    labelName: TrConstants.dueWeekOfMonth.tr,
                    onSelected: (id) =>
                        controller.onSelectProcessWeekOfMonth(id),
                    hint: TrConstants.enterDueWeekOfMonth.tr,
                    selectedValue: selectedWeekOfMonth == null
                        ? null
                        : LabeledDropdownValue(
                            id: selectedWeekOfMonth.id,
                            name: selectedWeekOfMonth.name),
                    items: WeekOfMonth.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    dropDownState:
                        controller.processTextfields.value.weekOfMonthState,
                  ),
                  16.vspace,
                ],
                if (selectedRecurrenceFrequency?.permissions.showDayOfYear ==
                    true) ...[
                  LabeledTextField(
                    labelName: TrConstants.dueDayOfYear.tr,
                    keyboardType: TextInputType.text,
                    fieldHintText: TrConstants.enterDueDayOfYear.tr,
                    textFieldState:
                        controller.processTextfields.value.dayOfYearState,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    onChanged: (val) =>
                        controller.onChangedDayOfYear(val, isProcess: true),
                  ),
                  16.vspace,
                ],
                if (selectedRecurrenceFrequency?.permissions.showMonthOfYear ==
                    true) ...[
                  LabeledDropdown(
                    labelName: TrConstants.dueMonthOfYear.tr,
                    onSelected: (id) =>
                        controller.onSelectProcessRecurMonthOfyear(id),
                    hint: TrConstants.selectDueMonthOfYear.tr,
                    dropDownState:
                        controller.processTextfields.value.monthOfYearState,
                    selectedValue:
                        controller.processTextfields.value.monthOfYear == null
                            ? null
                            : LabeledDropdownValue(
                                id: controller
                                    .processTextfields.value.monthOfYear!.id,
                                name: controller
                                    .processTextfields.value.monthOfYear!.name),
                    items: RecurMonthOfYear.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                  ),
                  16.vspace,
                ],
                if (selectedRecurrenceFrequency
                        ?.permissions.showMonthOfHalfYearly ==
                    true) ...[
                  LabeledDropdown(
                    labelName: TrConstants.dueMonthOfHalfYearly.tr,
                    dropDownState: controller
                        .processTextfields.value.monthOfHalfYearlyState,
                    hint: TrConstants.selectDueMonthOfHalfYearly.tr,
                    selectedValue:
                        controller.processTextfields.value.monthOfHalfYearly ==
                                null
                            ? null
                            : LabeledDropdownValue(
                                id: controller.processTextfields.value
                                    .monthOfHalfYearly!.id,
                                name: controller.processTextfields.value
                                    .monthOfHalfYearly!.name),
                    onSelected: (id) =>
                        controller.onSelectProcessMonthOfHalfYearly(id),
                    items: RecurMonthOfHalfYearly.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                  ),
                  16.vspace,
                ],
                if (selectedRecurrenceFrequency
                        ?.permissions.showMonthOfQuarter ==
                    true) ...[
                  LabeledDropdown(
                    labelName: TrConstants.dueMonthOfQuarter.tr,
                    onSelected: (id) =>
                        controller.onSelectProcessRecurMonthOfQuarter(id),
                    hint: TrConstants.selectDueMonthOfQuarter.tr,
                    selectedValue: controller
                                .processTextfields.value.monthOfQuarter ==
                            null
                        ? null
                        : LabeledDropdownValue(
                            id: controller
                                .processTextfields.value.monthOfQuarter!.id,
                            name: controller
                                .processTextfields.value.monthOfQuarter!.name),
                    items: RecurMonthOfQuarter.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    dropDownState:
                        controller.processTextfields.value.monthOfQuarterState,
                  ),
                ],
              ],
            );
    });
  }
}
