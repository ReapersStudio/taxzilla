import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

enum RejectRequestStatus {
  pending(id: 'pending', name: 'Pending', color: Colors.amber),
  approved(id: 'approved', name: 'Approved', color: Colors.green),
  rejected(id: 'rejected', name: 'Rejected', color: Colors.red);

  const RejectRequestStatus({
    required this.id,
    required this.name,
    required this.color,
  });

  final String name;
  final String id;
  final Color color;
}

extension RejectRequestStatusConverter on String? {
  RejectRequestStatus? get toRejectRequestStatus =>
      RejectRequestStatus.values.firstWhereOrNull((e) => e.id == this);
}
