import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:taxzilla_app/modules/services/data/model/textfileds/cro_based_assign_to_textfield.dart';
import 'package:taxzilla_app/modules/services/domain/resources/process_assign_type.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_half_yearly.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_quarter.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recur_month_of_year.dart';
import 'package:taxzilla_app/modules/services/domain/resources/recurrence_frequency.dart';
import 'package:taxzilla_app/modules/services/domain/resources/week_of_month.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';

class ProcessTextfields {
  TextFieldState processNameState;

  TextFieldState assignTypeState;
  ProcessAssignType? assignType;

  TextFieldState assignToState;
  FilterUserData? assignTo;

  TextFieldState dayState;
  DateTime? day;

  TextFieldState dayOfMonthState;
  int? dayOfMonth;

  List<int> daysOfWeek;

  TextFieldState weekOfMonthState;
  WeekOfMonth? weekOfMonth;

  TextFieldState dayOfYearState;
  int? dayOfYear;

  TextFieldState monthOfYearState;
  RecurMonthOfYear? monthOfYear;

  TextFieldState monthOfQuarterState;
  RecurMonthOfQuarter? monthOfQuarter;

  TextFieldState monthOfHalfYearlyState;
  RecurMonthOfHalfYearly? monthOfHalfYearly;

  TextFieldState intervalState;

  TextFieldState recurrenceFrequencyState;
  RecurrenceFrequency? recurrenceFrequency;

  List<CroBasedAssignToTextfield> croBasedAssignTo;

  ProcessTextfields({
    required this.assignToState,
    required this.processNameState,
    required this.assignTypeState,
    required this.dayOfMonthState,
    required this.dayOfYearState,
    required this.monthOfYearState,
    required this.monthOfQuarterState,
    required this.monthOfHalfYearlyState,
    required this.weekOfMonthState,
    required this.intervalState,
    required this.recurrenceFrequencyState,
    required this.croBasedAssignTo,
    required this.dayState,
    required this.daysOfWeek,
    this.day,
    this.dayOfYear,
    this.assignTo,
    this.dayOfMonth,
    this.monthOfYear,
    this.weekOfMonth,
    this.monthOfQuarter,
    this.monthOfHalfYearly,
    this.recurrenceFrequency,
    this.assignType,
  });
}
