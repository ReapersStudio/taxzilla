import 'package:collection/collection.dart';

enum Period {
  daily(id: 'daily', name: 'Daily'),
  weekly(id: 'week', name: 'Weekly'),
  monthly(id: 'month', name: 'Monthly'),
  halfYearly(id: 'half_year', name: 'Half-Yearly'),
  yearly(id: 'year', name: 'Yearly');

  const Period({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension PeriodConvertor on String? {
  Period? toPeriod() =>
      this == null ? null : Period.values.firstWhereOrNull((e) => e.id == this);
}
