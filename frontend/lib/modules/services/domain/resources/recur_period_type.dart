import 'package:collection/collection.dart';

enum RecurPeriodType {
  current(id: 'current', name: 'Current'),
  previous(id: 'previous', name: 'Previous'),
  next(id: 'next', name: 'Next');

  const RecurPeriodType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension RecurPeriodTypeConvertor on String? {
  RecurPeriodType? toRecurPeriodType() => this == null
      ? null
      : RecurPeriodType.values
          .firstWhereOrNull((e) => e.id.toLowerCase() == this!.toLowerCase());
}
