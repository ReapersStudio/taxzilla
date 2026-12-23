import 'package:collection/collection.dart';

enum DueDateType {
  fixed(id: 'fixed', name: 'Fixed'),
  periodic(id: 'periodic', name: 'Periodic');

  const DueDateType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension DueDateTypeConvertor on String? {
  DueDateType? toDueDateType() => this == null
      ? null
      : DueDateType.values.firstWhereOrNull((e) => e.id == this);
}
