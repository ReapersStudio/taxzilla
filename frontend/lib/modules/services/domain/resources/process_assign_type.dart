import 'package:collection/collection.dart';

enum ProcessAssignType {
  direct(id: 'direct', name: 'Direct'),
  croBased(id: 'croBased', name: 'CRO Based');

  const ProcessAssignType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension ProcessAssignTypeConvertor on String? {
  ProcessAssignType? toProcessAssignType() => this == null
      ? null
      : ProcessAssignType.values.firstWhereOrNull((e) => e.id == this);

  ProcessAssignType? toProcessAssignTypeFromName() => this == null
      ? null
      : ProcessAssignType.values
          .firstWhereOrNull((e) => e.name.toLowerCase() == this?.toLowerCase());
}
