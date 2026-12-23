import 'package:collection/collection.dart';

enum JobType {
  operational(id: 'operational', name: 'Operational'),
  nonOperational(id: 'nonOperational', name: 'Non-Operational');

  const JobType({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension JobTypeConvertor on String? {
  JobType? get toJobType => this == null
      ? null
      : JobType.values.firstWhereOrNull((e) => e.id == this);
}
