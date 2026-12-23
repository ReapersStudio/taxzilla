import 'package:collection/collection.dart';
import 'package:taxzilla_app/modules/services/data/model/recur_layout_permission.dart';

enum RecurrenceFrequency {
  daily(
    id: 'daily',
    name: 'Daily',
    permissions: RecurLayoutPermissions(
      showInterval: true,
    ),
  ),
  weekly(
    id: 'weekly',
    name: 'Weekly',
    permissions: RecurLayoutPermissions(
      showInterval: true,
      showDaysOfWeek: true,
    ),
  ),
  monthly(
    id: 'monthly',
    name: 'Monthly',
    permissions: RecurLayoutPermissions(
      showInterval: true,
      showDayOfMonth: true,
      showMonthOfYear: true,
      showWeekOfMonth: true,
    ),
  ),
  quarterly(
    id: 'quarterly',
    name: 'Quarterly',
    permissions: RecurLayoutPermissions(
      showInterval: true,
      showMonthOfQuarter: true,
      showDayOfMonth: true,
    ),
  ),
  halfYearly(
    id: 'halfYearly',
    name: 'Half Yearly',
    permissions: RecurLayoutPermissions(
      showInterval: true,
      showDayOfMonth: true,
      showMonthOfHalfYearly: true,
    ),
  ),
  yearly(
    id: 'yearly',
    name: 'Yearly',
    permissions: RecurLayoutPermissions(
      showDayOfMonth: true,
      showDayOfYear: true,
      showMonthOfYear: true,
      showInterval: true,
    ),
  );

  const RecurrenceFrequency({
    required this.id,
    required this.name,
    required this.permissions,
  });

  final String id;
  final String name;
  final RecurLayoutPermissions permissions;
}

extension RecurrenceFrequencyConvertor on String? {
  RecurrenceFrequency? get toRecurrenceFrequency => this == null
      ? null
      : RecurrenceFrequency.values.firstWhereOrNull(
          (e) => e.id.toLowerCase() == this!.trim().toLowerCase());

  RecurrenceFrequency? get toRecurrenceFrequencyFromName => this == null
      ? null
      : RecurrenceFrequency.values.firstWhereOrNull(
          (e) => e.name.toLowerCase() == this!.trim().toLowerCase());
}
