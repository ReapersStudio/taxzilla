import 'package:collection/collection.dart';

enum JobFrequency {
  recurring(id: 'recurring', name: 'Recurring'),
  nonRecurring(id: 'non-recurring', name: 'Non-Recurring');

  const JobFrequency({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension JobFrequencyConvertor on String? {
  JobFrequency? toJobFrequency() => this == null
      ? null
      : JobFrequency.values.firstWhereOrNull((e) => e.id == this);
}
