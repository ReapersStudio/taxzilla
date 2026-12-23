import 'package:collection/collection.dart';

enum ReviewStatus {
  approved(id: 'approved', name: 'Approved'),
  rejected(id: 'rejected', name: 'Rejected');

  const ReviewStatus({
    required this.id,
    required this.name,
  });

  final String name;
  final String id;
}

extension ReviewStatusConverter on String? {
  ReviewStatus? toReviewStatus() =>
      ReviewStatus.values.firstWhereOrNull((e) => e.id == this);
}
