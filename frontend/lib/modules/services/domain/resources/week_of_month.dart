import 'package:collection/collection.dart';

enum WeekOfMonth {
  firstWeek(id: '1', name: 'First Week', value: 1),
  secondWeek(id: '2', name: 'Second Week', value: 2),
  thirdWeek(id: '3', name: 'Third Week', value: 3),
  fourthWeek(id: '4', name: 'Fourth Week', value: 4);

  const WeekOfMonth({
    required this.id,
    required this.name,
    required this.value,
  });
  final String id;
  final String name;
  final int value;
}

extension RecurTypeConvertor on String? {
  WeekOfMonth? toWeekOfMonth() => this == null
      ? null
      : WeekOfMonth.values.firstWhereOrNull((e) => e.id == this);
}
