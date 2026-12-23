import 'package:collection/collection.dart';

enum RecurPeriodEnum {
  month(id: 'month', name: 'Month'),
  quarter(id: 'quarter', name: 'Quarter'),
  quarterMonth(id: 'quarterMonth', name: 'Quarter Month'),
  halfYear(id: 'halfYear', name: 'Half Year'),
  year(id: 'year', name: 'Year'),
  financialYear(id: 'financialYear', name: 'Financial Year'),
  fyQuarter(id: 'fyQuarter', name: 'FY Quarter'),
  fyQuarterMonth(id: 'fyQuarterMonth', name: 'FY QuarterMonth'),
  assessmentYear(id: 'assessmentYear', name: 'Assessment Year');

  const RecurPeriodEnum({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension RecurPeriodEnumConvertor on String? {
  RecurPeriodEnum? toRecurPeriodEnum() => this == null
      ? null
      : RecurPeriodEnum.values
          .firstWhereOrNull((e) => e.id.toLowerCase() == this!.toLowerCase());

  RecurPeriodEnum? toRecurPeriodEnumFromName() => this == null
      ? null
      : RecurPeriodEnum.values
          .firstWhereOrNull((e) => e.name.toLowerCase() == this!.toLowerCase());
}
