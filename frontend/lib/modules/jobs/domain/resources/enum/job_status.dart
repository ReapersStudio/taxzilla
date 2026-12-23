import 'package:collection/collection.dart';

enum JobStatus {
  draft(id: 'draft', name: 'Draft'),
  pending(id: 'pending', name: 'Pending'),
  inProgress(id: 'inProgress', name: 'In-Progress'),
  done(id: 'done', name: 'Done'),
  cancelled(id: 'cancelled', name: 'Cancelled');

  const JobStatus({
    required this.id,
    required this.name,
  });

  final String id;
  final String name;
}

extension JobStatusConvertor on String? {
  JobStatus? toJobStatus() => this == null
      ? null
      : JobStatus.values.firstWhereOrNull((e) => e.id == this);
}
