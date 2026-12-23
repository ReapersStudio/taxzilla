import 'package:collection/collection.dart';

enum RecurMonthOfHalfYearly {
  firstMonthOfHalfYearly(id: '1', name: 'Jan,Jul', value: 1),
  secondMonthOfHalfYearly(id: '2', name: 'Feb,Aug', value: 2),
  thirdMonthOfHalfYearly(id: '3', name: 'Mar,Sep', value: 3),
  fourthMonthOfHalfYearly(id: '4', name: 'Apr,Oct', value: 4),
  fifthMonthOfHalfYearly(id: '5', name: ' May,Nov', value: 5),
  sixthMonthOfHalfYearly(id: '6', name: ' June,Dec', value: 6);

  const RecurMonthOfHalfYearly({
    required this.id,
    required this.name,
    required this.value,
  });
  final int value;
  final String id;
  final String name;
}

extension RecurTypeConvertor on String? {
  RecurMonthOfHalfYearly? toRecurMonthOfHalfYearly() => this == null
      ? null
      : RecurMonthOfHalfYearly.values.firstWhereOrNull((e) => e.id == this);
}
