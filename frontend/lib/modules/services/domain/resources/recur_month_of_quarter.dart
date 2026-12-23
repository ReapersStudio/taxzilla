import 'package:collection/collection.dart';

enum RecurMonthOfQuarter {
  firstMonthQuarter(id: '1', name: 'Jan,Apr,Jul,Oct', value: 1),
  secondMonthQuarter(id: '2', name: 'Feb,May,Aug,Nov', value: 2),
  thirdMonthQuarter(id: '3', name: 'Mar,Jun,Sep,Dec', value: 3);

  const RecurMonthOfQuarter({
    required this.id,
    required this.name,
    required this.value,
  });
  final String id;
  final String name;
  final int value;
}

extension RecurTypeConvertor on String? {
  RecurMonthOfQuarter? toRecurMonthOfQuarter() => this == null
      ? null
      : RecurMonthOfQuarter.values.firstWhereOrNull((e) => e.id == this);
}
