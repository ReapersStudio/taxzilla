import 'package:collection/collection.dart';

enum JobSortByType {
  name(title: 'Name', id: 'name'),
  createdAt(title: 'Recently Created', id: 'createdAt'),
  updatedAt(title: 'Recently Updated', id: 'updatedAt'),
  dueAt(title: 'DueAt', id: 'dueAt'),
  status(title: 'Job Status', id: 'status'),
  assignTo(title: 'PRO', id: 'assignedTo.name'),
  account(title: 'Account', id: 'account.name'),
  cro(title: 'CRO', id: 'cro.name.first'),
  service(title: 'Service', id: 'service.name'),
  vertical(title: 'Vertical', id: 'service.vertical.name'),
  job(title: 'Job', id: 'jobId');

  const JobSortByType({
    required this.title,
    required this.id,
  });

  final String title;
  final String id;
}

extension JobSortByTypeConvertor on String? {
  JobSortByType? get toJobSortByType => this == null
      ? null
      : JobSortByType.values.firstWhereOrNull((e) => e.name == this);
}
