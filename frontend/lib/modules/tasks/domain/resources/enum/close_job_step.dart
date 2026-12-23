import 'package:collection/collection.dart';

enum CloseJobStep {
  isCancelled(id: 'isCancelled', name: 'Is Cancelled'),
  occurrence(id: 'occurrence', name: 'Occurrence'),
  compliant(id: 'compliant', name: 'Compliant'),
  followUp(id: 'followUp', name: 'FollowUp');

  const CloseJobStep({
    required this.id,
    required this.name,
  });

  final String name;
  final String id;
}

extension CloseJobStepConverter on String? {
  CloseJobStep? toCloseJobStep() =>
      CloseJobStep.values.firstWhereOrNull((e) => e.id == this);
}
