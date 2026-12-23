import 'package:collection/collection.dart';

enum ApprovalStatus {
  any(name: 'Any'),
  approved(name: 'Approved'),
  notApproved(name: 'Not Approved');

  const ApprovalStatus({
    required this.name,
  });

  final String name;
}

extension ApprovalStatusExtension on String? {
  ApprovalStatus? toApprovalStatus() => this == null
      ? null
      : ApprovalStatus.values.firstWhereOrNull((e) => e.name == this);
}
