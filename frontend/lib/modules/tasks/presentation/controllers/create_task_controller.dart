import 'dart:developer';

import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/dashboard_controller.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/resources/process_assign_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_half_yearly.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_quarter.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_year.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recurrence_period.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recurrence_frequency.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/week_days.dart';
import 'package:taxzilla_app/modules/services/domain/resources/week_of_month.dart';
import 'package:taxzilla_app/modules/tasks/domain/use_cases/tasks_use_case.dart';
import 'package:taxzilla_app/shared/data/data_source/event_service.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_const.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_events.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/alert_message.dart';

class CreateTaskController extends GetxController {
  final TasksUseCase _tasksUseCase;
  final DashboardController _dashboardController;
  final EventService _eventService;

  RxBool isInitializing = true.obs;
  RxBool isCreatingTask = false.obs;
  Rx<TextFieldState> nameState = TextFieldState().obs;

  Rx<DateTime>? workPeriodStartAt;
  Rx<TextFieldState> workPeriodStartAtState = TextFieldState().obs;

  /// For RecurAt
  List<WeekDays> get days => WeekDays.values;

  bool isSelectedDay(int id) => selectedWeekDays.any((e) => e == id);
  RxList<int> selectedWeekDays = <int>[].obs;

  Rx<TextFieldState> repeatTypeState = TextFieldState().obs;
  Rx<TextFieldState> recurrenceFrequencyState = TextFieldState().obs;
  Rx<TextFieldState> recurrenceIntervalState = TextFieldState().obs;
  Rx<TextFieldState> dayOfMonthState = TextFieldState().obs;
  Rx<TextFieldState> dayOfYearState = TextFieldState().obs;
  Rx<TextFieldState> weekOfMonthState = TextFieldState().obs;
  Rx<TextFieldState> monthOfQuarterState = TextFieldState().obs;
  Rx<TextFieldState> monthOfHalfYearlyState = TextFieldState().obs;
  Rx<TextFieldState> monthOfYearState = TextFieldState().obs;
  Rx<TextFieldState> dayState = TextFieldState().obs;
  List<RepeatType> repeatTypeList =
      RepeatType.values.where((e) => e != RepeatType.renewal).toList();
  Rx<RepeatType> selectedRepeatType = RepeatType.once.obs;
  Rx<RecurMonthOfHalfYearly>? selectedRecurMonthOfHalfYearly;
  Rx<RecurMonthOfQuarter>? selectedRecurMonthOfQuarter;
  Rx<RecurMonthOfYear>? selectedRecurMonthOfYear;
  Rx<WeekOfMonth>? selectedWeekOfMonth;
  Rx<RecurrenceFrequency> selectedRecurrenceFrequency =
      RecurrenceFrequency.daily.obs;
  Rx<DateTime>? recurrenceDay;

  Rx<FilterUserData>? assignedTo;
  Rx<TextFieldState> assignedToState = TextFieldState().obs;

  Rx<FilterUserData>? reportingTo;
  Rx<TextFieldState> reportingToState = TextFieldState().obs;

  /// Process
  ///
  bool isSelectedDayInProcess(int id) =>
      selectedProcessWeekDays.any((e) => e == id);
  RxList<int> selectedProcessWeekDays = <int>[].obs;

  Rx<TextFieldState> processAssignTypeState = TextFieldState().obs;
  Rx<TextFieldState> processDayState = TextFieldState().obs;
  Rx<TextFieldState> processDayOfMonthState = TextFieldState().obs;
  Rx<TextFieldState> processWeekOfMonthState = TextFieldState().obs;
  Rx<TextFieldState> processDayOfYearState = TextFieldState().obs;
  Rx<TextFieldState> processMonthOfYearState = TextFieldState().obs;
  Rx<TextFieldState> processMonthOfQuarterState = TextFieldState().obs;
  Rx<TextFieldState> processMonthOfHalfYearlyState = TextFieldState().obs;
  Rx<TextFieldState> processIntervalState = TextFieldState().obs;
  Rx<TextFieldState> processRecurrenceFrequencyState = TextFieldState().obs;

  Rx<RecurrenceFrequency> processRecurrenceFrequency =
      RecurrenceFrequency.daily.obs;
  Rx<RecurMonthOfHalfYearly>? processMonthOfHalfYearly;
  Rx<RecurMonthOfQuarter>? processMonthOfQuarter;
  Rx<RecurMonthOfYear>? processMonthOfYear;
  Rx<WeekOfMonth>? processWeekOfMonth;
  Rx<RecurrencePeriod> processRecurrencePeriod = RecurrencePeriod.current.obs;
  Rx<ProcessAssignType> processAssignedType = ProcessAssignType.direct.obs;
  Rx<DateTime>? processDay;

  CreateTaskController(
    this._tasksUseCase,
    this._dashboardController,
    this._eventService,
  );

  @override
  void onInit() {
    super.onInit();

    _eventService.listenEvent(AppEvents.clearCreateTask, () {
      clear();
    });

    isInitializing.value = false;
  }

  bool get _isCreateTaskValid {
    if (nameState.text.isEmpty) {
      nameState.error(TrConstants.nameCannotBeEmpty.tr);
      return false;
    }
    nameState.clearError();

    return true;
  }

  void createTask() async {
    if (isCreatingTask.value || !_isCreateTaskValid) return;

    isCreatingTask.value = true;

    final response = await _tasksUseCase.createTask(
      name: nameState.text,
      startAt: workPeriodStartAt?.value,
      dueAt: workPeriodStartAt?.value,
      dueRecurrence: selectedRepeatType.value == RepeatType.once
          ? null
          : RecurAt(
              type: processRecurrenceFrequency.value.id,
              day: processDay?.value,
              dayOfMonth: processDayOfMonthState.text.isEmpty
                  ? null
                  : int.tryParse(processDayOfMonthState.text),
              dayOfYear: processDayOfYearState.text.isEmpty
                  ? null
                  : int.tryParse(processDayOfYearState.text),
              interval: processIntervalState.text.isEmpty
                  ? null
                  : int.tryParse(processIntervalState.text),
              monthOfHalfYearly: processMonthOfHalfYearly?.value.value,
              monthOfQuarter: processMonthOfQuarter?.value.value,
              dayOfWeek: selectedProcessWeekDays.isEmpty
                  ? null
                  : selectedProcessWeekDays,
              monthOfYear: processMonthOfYear?.value.value,
              weekOfMonth: processWeekOfMonth?.value.value,
            ),
      repeatType: selectedRepeatType.value,
      assignedTo: assignedTo == null ? null : [assignedTo!.value.id],
      reportingTo: reportingTo?.value.id,
      recurrence: selectedRepeatType.value == RepeatType.once
          ? null
          : RecurAt(
              type: selectedRecurrenceFrequency.value.id,
              day: recurrenceDay?.value,
              dayOfMonth: dayOfMonthState.text.isEmpty
                  ? null
                  : int.tryParse(dayOfMonthState.text),
              dayOfYear: dayOfYearState.text.isEmpty
                  ? null
                  : int.tryParse(dayOfYearState.text),
              interval: recurrenceIntervalState.text.isEmpty
                  ? null
                  : int.tryParse(recurrenceIntervalState.text),
              monthOfHalfYearly: selectedRecurMonthOfHalfYearly?.value.value,
              monthOfQuarter: selectedRecurMonthOfQuarter?.value.value,
              dayOfWeek: selectedWeekDays.isEmpty ? null : selectedWeekDays,
              monthOfYear: selectedRecurMonthOfYear?.value.value,
              weekOfMonth: selectedWeekOfMonth?.value.value,
            ),
    );

    if (response.status.isNotSuccess) {
      isCreatingTask.value = false;
      return Get.context?.showError(response.message ?? '');
    }

    clear();
    Get.back(id: _dashboardController.id);
    _eventService.addEvent(AppEvents.taskCreated);
    return Get.context?.showSuccess(response.message ?? '');
  }

  void onSelectRepeatType(String? id) {
    RepeatType? repeatType = id.toRepeatType;

    if (repeatType == null) return;

    repeatTypeState.value.controller.text = repeatType.name;
    selectedRepeatType.value = repeatType;

    if (repeatType == RepeatType.recurring) {
      setWorkPeriodStartAt(DateTime.now());
    }
  }

  void onSelectRecurrenceFrequency(String? id) {
    if (id == null) return;

    RecurrenceFrequency? recurrenceFrequency = id.toRecurrenceFrequency;

    if (recurrenceFrequency == null) return;

    recurrenceFrequencyState.value.controller.text = recurrenceFrequency.name;

    selectedRecurrenceFrequency.value = recurrenceFrequency;
  }

  void onSelectWeekDay(int id) {
    isInitializing.value = true;
    if (selectedWeekDays.any((e) => e == id)) {
      selectedWeekDays.remove(id);
      isInitializing.value = false;
      return;
    }

    selectedWeekDays.add(id);
    isInitializing.value = false;

    log('Tag: onselectweekday ${selectedWeekDays.toString()}');
  }

  void onSelectWeekDayInProcess(int id) {
    isInitializing.value = true;
    if (selectedProcessWeekDays.any((e) => e == id)) {
      selectedProcessWeekDays.remove(id);
      isInitializing.value = false;
      return;
    }

    selectedProcessWeekDays.add(id);
    isInitializing.value = false;

    log('Tag: on Selectweekday In Process ${selectedProcessWeekDays.toString()}');
  }

  void onChangedDayOfMonth(String value, {bool isProcess = false}) {
    int? day = int.tryParse(value);
    if (day == null || day > 31) {
      if (!isProcess) dayOfMonthState.clear();
      if (isProcess) processDayOfMonthState.clear();
      return;
    }

    if (!isProcess) dayOfMonthState.value.controller.text = value;
    if (isProcess) processDayOfMonthState.value.controller.text = value;
  }

  void onChangedWeekOfMonth(String value, {bool isProcess = false}) {
    int? week = int.tryParse(value);
    if (week == null || week > 4) {
      if (!isProcess) weekOfMonthState.clear();
      if (isProcess) processWeekOfMonthState.clear();
      return;
    }

    if (!isProcess) weekOfMonthState.value.controller.text = value;
    if (isProcess) processWeekOfMonthState.value.controller.text = value;
  }

  void onChangedDayOfYear(String value, {bool isProcess = false}) {
    int? day = int.tryParse(value);
    if (day == null || day > 365) {
      if (!isProcess) dayOfYearState.clear();
      if (isProcess) processDayOfYearState.clear();
      return;
    }

    if (!isProcess) dayOfYearState.value.controller.text = value;
    if (isProcess) processDayOfYearState.value.controller.text = value;
  }

  void onSelectRecurMonthOfHalfYearly(String? id) {
    if (id == null) return;

    RecurMonthOfHalfYearly? recurMonthOfHalfYearly =
        id.toRecurMonthOfHalfYearly();
    if (recurMonthOfHalfYearly == null) return;
    monthOfHalfYearlyState.value.controller.text = recurMonthOfHalfYearly.name;

    if (selectedRecurMonthOfHalfYearly == null) {
      selectedRecurMonthOfHalfYearly = recurMonthOfHalfYearly.obs;
      return;
    }

    selectedRecurMonthOfHalfYearly!.value = recurMonthOfHalfYearly;
  }

  void onSelectRecurMonthOfQuarter(String? id) {
    if (id == null) return;

    RecurMonthOfQuarter? recurMonthOfQuarter = id.toRecurMonthOfQuarter();
    if (recurMonthOfQuarter == null) return;
    monthOfQuarterState.value.controller.text = recurMonthOfQuarter.name;

    if (selectedRecurMonthOfQuarter == null) {
      selectedRecurMonthOfQuarter = recurMonthOfQuarter.obs;
      return;
    }

    selectedRecurMonthOfQuarter!.value = recurMonthOfQuarter;
  }

  void onSelectWeekOfMonth(String? id) {
    if (id == null) return;

    WeekOfMonth? weekOfMonth = id.toWeekOfMonth();
    if (weekOfMonth == null) return;
    weekOfMonthState.value.controller.text = weekOfMonth.name;
    if (selectedWeekOfMonth == null) {
      selectedWeekOfMonth = weekOfMonth.obs;
      return;
    }

    selectedWeekOfMonth!.value = weekOfMonth;
  }

  void onSelectRecurMonthOfyear(String? id) {
    if (id == null) return;

    RecurMonthOfYear? recurMonthOfYear = id.toRecurMonthOfYear();
    if (recurMonthOfYear == null) return;
    monthOfYearState.value.controller.text = recurMonthOfYear.name;
    if (selectedRecurMonthOfYear == null) {
      selectedRecurMonthOfYear = recurMonthOfYear.obs;
      return;
    }

    selectedRecurMonthOfYear!.value = recurMonthOfYear;
  }

  void onSelectProcessWeekOfMonth(String? id) {
    if (id == null) return;

    WeekOfMonth? weekOfMonth = id.toWeekOfMonth();
    if (weekOfMonth == null) return;
    processWeekOfMonthState.value.controller.text = weekOfMonth.name;
    if (processWeekOfMonth == null) {
      processWeekOfMonth = weekOfMonth.obs;
      return;
    }

    processWeekOfMonth!.value = weekOfMonth;
  }

  void onSelectProcessMonthOfHalfYearly(String? id) {
    RecurMonthOfHalfYearly? recurMonthOfHalfYearly =
        id.toRecurMonthOfHalfYearly();
    if (recurMonthOfHalfYearly == null) return;

    processMonthOfHalfYearlyState.value.controller.text =
        recurMonthOfHalfYearly.name;

    if (processMonthOfHalfYearly == null) {
      processMonthOfHalfYearly = recurMonthOfHalfYearly.obs;
      return;
    }

    processMonthOfHalfYearly!.value = recurMonthOfHalfYearly;
  }

  void onSelectProcessRecurMonthOfQuarter(String? id) {
    RecurMonthOfQuarter? recurMonthOfQuarter = id.toRecurMonthOfQuarter();
    if (recurMonthOfQuarter == null) return;

    processMonthOfQuarterState.value.controller.text = recurMonthOfQuarter.name;

    if (processMonthOfQuarter == null) {
      processMonthOfQuarter = recurMonthOfQuarter.obs;
      return;
    }

    processMonthOfQuarter!.value = recurMonthOfQuarter;
  }

  void onSelectProcessRecurMonthOfyear(String? id) {
    RecurMonthOfYear? recurMonthOfYear = id.toRecurMonthOfYear();
    if (recurMonthOfYear == null) return;

    processMonthOfYearState.value.controller.text = recurMonthOfYear.name;

    if (processMonthOfYear == null) {
      processMonthOfYear = recurMonthOfYear.obs;
      return;
    }

    processMonthOfYear!.value = recurMonthOfYear;
  }

  void onChangeAssignTo(FilterUserData? user) {
    if (user == null) return;

    isInitializing.value = true;
    assignedToState.value.controller.text = user.name;

    if (assignedTo == null) {
      assignedTo = user.obs;
      isInitializing.value = false;
      return;
    }

    assignedTo!.value = user;
    isInitializing.value = false;
  }

  void onChangeReportTo(FilterUserData? user) {
    if (user == null) return;

    isInitializing.value = true;
    reportingToState.value.controller.text = user.name;

    if (reportingTo == null) {
      reportingTo = user.obs;
      isInitializing.value = false;
      return;
    }

    reportingTo!.value = user;
    isInitializing.value = false;
  }

  void onChangeProcessRecurrenceFrequency(String? id) {
    final RecurrenceFrequency? type = id.toRecurrenceFrequency;

    if (type == null) return;

    processRecurrenceFrequencyState.value.controller.text = type.name;

    processRecurrenceFrequency.value = type;
  }

  void selectRecurrenceDay() async {
    final date = await selectDate(recurrenceDay?.value, 'Recurrence Day',
        firstDate: AppConstants.firstDate);
    setRecurAtDate(date);
  }

  void setRecurAtDate(DateTime? selectedDate) {
    if (selectedDate == null) return;

    dayState.value.controller.text = selectedDate.toDDMMMYYYYWithSpace;

    if (recurrenceDay == null) {
      recurrenceDay = selectedDate.obs;
      return;
    }

    recurrenceDay!.value = selectedDate;
  }

  void selectProcessDay() async {
    final date = await selectDate(processDay?.value, 'Due At',
        firstDate: DateTime.now());
    setProcessDay(date);
  }

  void setProcessDay(DateTime? selectedDate) {
    if (selectedDate == null) return;

    processDayState.value.controller.text = selectedDate.toDDMMMYYYYWithSpace;

    if (processDay == null) {
      processDay = selectedDate.obs;
      return;
    }

    processDay!.value = selectedDate;
  }

  void selectWorkPeriod() async {
    if (selectedRepeatType.value != RepeatType.once) {
      final startAt = await selectDate(
          workPeriodStartAt?.value, 'Work Start At',
          firstDate: AppConstants.firstDate);
      if (startAt == null) return;
      setWorkPeriodStartAt(startAt);
    }
  }

  Future<DateTime?> selectDate(
    DateTime? initialDate,
    String title, {
    DateTime? firstDate,
  }) async {
    if (Get.context == null) return null;

    return await showDatePicker(
      context: Get.context!,
      lastDate: AppConstants.lastDate,
      firstDate: firstDate ?? DateTime.now(),
      helpText: title,
      initialDate: initialDate ?? DateTime.now(),
    );
  }

  void setWorkPeriodStartAt(DateTime? selectedDate) {
    if (selectedDate == null) return;

    workPeriodStartAtState.value.controller.text =
        selectedDate.toDDMMMYYYYWithSpace;

    if (workPeriodStartAt == null) {
      workPeriodStartAt = selectedDate.obs;
      return;
    }

    workPeriodStartAt!.value = selectedDate;
  }

  void clear() {
    isInitializing.value = false;
    isCreatingTask.value = false;

    nameState.clear();
    assignedToState.clear();
    reportingToState.clear();

    assignedTo = null;
    reportingTo = null;
    workPeriodStartAt = null;
    workPeriodStartAtState.clear();

    /// For RecurAt
    selectedWeekDays.value = [];

    repeatTypeState.clear();
    recurrenceFrequencyState.clear();
    recurrenceIntervalState.clear();
    dayOfMonthState.clear();
    dayOfYearState.clear();
    weekOfMonthState.clear();
    monthOfQuarterState.clear();
    monthOfHalfYearlyState.clear();
    monthOfYearState.clear();
    dayState.clear();
    selectedRepeatType.value = RepeatType.once;
    selectedRecurMonthOfHalfYearly = null;
    selectedRecurMonthOfQuarter = null;
    selectedRecurMonthOfYear = null;
    selectedWeekOfMonth = null;
    processWeekOfMonth = null;
    selectedRecurrenceFrequency.value = RecurrenceFrequency.daily;

    /// Process
    ///
    selectedProcessWeekDays.value = [];

    processAssignTypeState.clear();
    processDayOfMonthState.clear();
    processWeekOfMonthState.clear();
    processDayOfYearState.clear();
    processMonthOfYearState.clear();
    processMonthOfQuarterState.clear();
    processMonthOfHalfYearlyState.clear();
    processIntervalState.clear();
    processRecurrenceFrequencyState.clear();

    processRecurrenceFrequency.value = RecurrenceFrequency.daily;
    processRecurrencePeriod.value = RecurrencePeriod.current;

    processMonthOfHalfYearly = null;
    processMonthOfQuarter = null;
    processMonthOfYear = null;
  }
}
