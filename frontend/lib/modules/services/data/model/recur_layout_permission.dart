class RecurLayoutPermissions {
  final bool showInterval;
  final bool showDaysOfWeek;
  final bool showDayOfMonth;
  final bool showDayOfYear;
  final bool showWeekOfMonth;
  final bool showMonthOfQuarter;
  final bool showMonthOfHalfYearly;
  final bool showMonthOfYear;
  final bool showDay;
  final bool showRecurrenceForPeriod;

  const RecurLayoutPermissions({
    this.showDay = false,
    this.showDayOfMonth = false,
    this.showDayOfYear = false,
    this.showDaysOfWeek = false,
    this.showInterval = false,
    this.showMonthOfHalfYearly = false,
    this.showMonthOfQuarter = false,
    this.showMonthOfYear = false,
    this.showRecurrenceForPeriod = false,
    this.showWeekOfMonth = false,
  });
}
