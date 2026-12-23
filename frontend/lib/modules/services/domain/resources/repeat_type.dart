import 'package:collection/collection.dart';

enum RepeatType {
  once(id: 'once', name: 'Once'),
  renewal(id: 'renewal', name: 'Renewal'),
  recurring(id: 'recurring', name: 'Recurring');

  const RepeatType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension RepeatTypeConvertor on String? {
  RepeatType? get toRepeatType => this == null
      ? null
      : RepeatType.values.firstWhereOrNull(
          (e) => e.id.toLowerCase() == this!.trim().toLowerCase());

  RepeatType? get toRepeatTypeFromName => this == null
      ? null
      : RepeatType.values.firstWhereOrNull(
          (e) => e.name.toLowerCase() == this!.trim().toLowerCase());
}
