import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

enum TaskDocumentStatus {
  pending(id: 'pending', name: 'Pending', color: AppColors.overdueColor),
  partial(id: 'partial', name: 'Partial', color: AppColors.pendingColor),
  received(id: 'received', name: 'Received', color: AppColors.confirmedColor);

  const TaskDocumentStatus({
    required this.id,
    required this.name,
    required this.color,
  });

  final String name;
  final String id;
  final Color color;
}

extension TaskDocumentStatusConverter on String? {
  TaskDocumentStatus? get toTaskDocumentStatus => TaskDocumentStatus.values
      .firstWhereOrNull((e) => e.id == this?.toLowerCase());
}
