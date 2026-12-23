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
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/modules/services/presentation/pages/service_detail/widgets/days_of_week_card.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class RepeatTypeCard extends GetView<ServiceController> {
  const RepeatTypeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        RepeatType? repeatType = controller.selectedRepeatType.value;
        RecurrenceFrequency selectedRecurrenceFrequency =
            controller.selectedRecurrenceFrequency.value;

        return controller.isFetchingService.value
            ? const Center(
                child: CircularProgressIndicator.adaptive(),
              )
            : Section(
                title: TrConstants.jobStartDateConfiguration.tr,
                children: [
                  LabeledDropdown(
                    isRequired: true,
                    labelName: TrConstants.repeatType.tr,
                    dropDownState: controller.repeatTypeState.value,
                    hint: TrConstants.selectRepeatType.tr,
                    enableSearch: false,
                    requestFocusOnTap: false,
                    selectedValue: LabeledDropdownValue(
                      id: controller.selectedRepeatType.value.id,
                      name: controller.selectedRepeatType.value.name,
                    ),
                    items: RepeatType.values
                        .map(
                            (e) => LabeledDropdownValue(id: e.id, name: e.name))
                        .toList(),
                    onSelected: controller.onSelectRepeatType,
                  ),
                  16.vspace,
                  if (repeatType != RepeatType.once) ...[
                    LabeledDropdown(
                      labelName: TrConstants.recurrenceFrequency.tr,
                      dropDownState: controller.recurrenceFrequencyState.value,
                      hint: TrConstants.selectRecurrenceFrequency.tr,
                      enableSearch: false,
                      requestFocusOnTap: false,
                      selectedValue: LabeledDropdownValue(
                        id: selectedRecurrenceFrequency.id,
                        name: selectedRecurrenceFrequency.name,
                      ),
                      items: RecurrenceFrequency.values
                          .map((e) =>
                              LabeledDropdownValue(id: e.id, name: e.name))
                          .toList(),
                      onSelected: controller.onSelectRecurrenceFrequency,
                    ),
                    16.vspace,
                    if (selectedRecurrenceFrequency
                        .permissions.showInterval) ...[
                      LabeledTextField(
                        labelName: TrConstants.interval.tr,
                        keyboardType: TextInputType.text,
                        fieldHintText: TrConstants.intervalHintText.tr,
                        textFieldState:
                            controller.recurrenceIntervalState.value,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly
                        ],
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                      ),
                      16.vspace,
                    ],
                    if (selectedRecurrenceFrequency
                        .permissions.showDaysOfWeek) ...[
                      DaysOfWeekCard(
                        onSelectWeekDay: controller.onSelectWeekDay,
                        selectedDays: controller.selectedWeekDays,
                      ),
                      16.vspace,
                    ],
                    if (selectedRecurrenceFrequency
                        .permissions.showDayOfMonth) ...[
                      Visibility(
                        visible: selectedRecurrenceFrequency
                            .permissions.showDayOfMonth,
                        child: LabeledTextField(
                          labelName: TrConstants.dayOfMonth.tr,
                          keyboardType: TextInputType.text,
                          fieldHintText: TrConstants.enterDayOfMonth.tr,
                          textFieldState: controller.dayOfMonthState.value,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          onChanged: controller.onChangedDayOfMonth,
                        ),
                      ),
                      16.vspace,
                    ],
                    if (selectedRecurrenceFrequency
                        .permissions.showWeekOfMonth) ...[
                      LabeledDropdown(
                        labelName: TrConstants.weekOfMonth.tr,
                        onSelected: controller.onSelectWeekOfMonth,
                        hint: TrConstants.enterWeekOfMonth.tr,
                        selectedValue: controller.selectedWeekOfMonth == null
                            ? null
                            : LabeledDropdownValue(
                                id: controller.selectedWeekOfMonth!.value.id,
                                name:
                                    controller.selectedWeekOfMonth!.value.name),
                        items: WeekOfMonth.values
                            .map((e) =>
                                LabeledDropdownValue(id: e.id, name: e.name))
                            .toList(),
                        dropDownState: controller.weekOfMonthState.value,
                      ),
                      16.vspace,
                    ],
                    if (selectedRecurrenceFrequency
                        .permissions.showDayOfYear) ...[
                      Visibility(
                        visible: selectedRecurrenceFrequency
                            .permissions.showDayOfYear,
                        child: LabeledTextField(
                          labelName: TrConstants.dayOfYear.tr,
                          keyboardType: TextInputType.text,
                          fieldHintText: TrConstants.enterDayOfYear.tr,
                          textFieldState: controller.dayOfYearState.value,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          onChanged: controller.onChangedDayOfYear,
                        ),
                      ),
                      16.vspace,
                    ],
                    if (selectedRecurrenceFrequency
                        .permissions.showMonthOfYear) ...[
                      LabeledDropdown(
                        labelName: TrConstants.monthOfYear.tr,
                        onSelected: controller.onSelectRecurMonthOfyear,
                        hint: TrConstants.selectMonthOfYear.tr,
                        selectedValue:
                            controller.selectedRecurMonthOfYear == null
                                ? null
                                : LabeledDropdownValue(
                                    id: controller
                                        .selectedRecurMonthOfYear!.value.id,
                                    name: controller
                                        .selectedRecurMonthOfYear!.value.name),
                        items: RecurMonthOfYear.values
                            .map((e) =>
                                LabeledDropdownValue(id: e.id, name: e.name))
                            .toList(),
                        dropDownState: controller.monthOfYearState.value,
                      ),
                      16.vspace,
                    ],
                    if (selectedRecurrenceFrequency
                        .permissions.showMonthOfHalfYearly) ...[
                      Visibility(
                        visible: selectedRecurrenceFrequency
                            .permissions.showMonthOfHalfYearly,
                        child: LabeledDropdown(
                          labelName: TrConstants.monthOfHalfYearly.tr,
                          dropDownState:
                              controller.monthOfHalfYearlyState.value,
                          hint: TrConstants.selectMonthOfHalfYearly.tr,
                          selectedValue:
                              controller.selectedRecurMonthOfHalfYearly == null
                                  ? null
                                  : LabeledDropdownValue(
                                      id: controller
                                          .selectedRecurMonthOfHalfYearly!
                                          .value
                                          .id,
                                      name: controller
                                          .selectedRecurMonthOfHalfYearly!
                                          .value
                                          .name),
                          onSelected: controller.onSelectRecurMonthOfHalfYearly,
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
                            labelName: TrConstants.monthOfQuarter.tr,
                            onSelected: controller.onSelectRecurMonthOfQuarter,
                            hint: TrConstants.selectMonthOfQuarter.tr,
                            selectedValue:
                                controller.selectedRecurMonthOfQuarter == null
                                    ? null
                                    : LabeledDropdownValue(
                                        id: controller
                                            .selectedRecurMonthOfQuarter!
                                            .value
                                            .id,
                                        name: controller
                                            .selectedRecurMonthOfQuarter!
                                            .value
                                            .name),
                            items: RecurMonthOfQuarter.values
                                .map((e) => LabeledDropdownValue(
                                    id: e.id, name: e.name))
                                .toList(),
                            dropDownState:
                                controller.monthOfQuarterState.value),
                      ),
                      16.vspace,
                    ],
                  ],
                ],
              );
      },
    );
  }
}
