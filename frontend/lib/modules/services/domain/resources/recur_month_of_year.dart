import 'package:collection/collection.dart';

enum RecurMonthOfYear {
  january(id: '1', name: 'January', value: 1),
  february(id: '2', name: 'February', value: 2),
  march(id: '3', name: 'March', value: 3),
  april(id: '4', name: 'April', value: 4),
  may(id: '5', name: 'May', value: 5),
  june(id: '6', name: 'June', value: 6),
  july(id: '7', name: 'July', value: 7),
  august(id: '8', name: 'August', value: 8),
  september(id: '9', name: 'September', value: 9),
  october(id: '10', name: 'October', value: 10),
  november(id: '11', name: 'November', value: 11),
  dectember(id: '12', name: 'December', value: 12);

  const RecurMonthOfYear({
    required this.id,
    required this.name,
    required this.value,
  });
  final String id;
  final String name;
  final int value;
}

extension RecurTypeConvertor on String? {
  RecurMonthOfYear? toRecurMonthOfYear() => this == null
      ? null
      : RecurMonthOfYear.values.firstWhereOrNull((e) => e.id == this);
}
