import 'package:collection/collection.dart';

enum RecurrencePeriod {
  current(id: 'current', name: 'Current'),
  previous(id: 'previous', name: 'Previous');

  const RecurrencePeriod({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension RecurrencePeriodConvertor on String? {
  RecurrencePeriod? toRecurrencePeriod() => this == null
      ? null
      : RecurrencePeriod.values.firstWhereOrNull(
          (e) => e.id.toLowerCase() == this!.trim().toLowerCase());
}
