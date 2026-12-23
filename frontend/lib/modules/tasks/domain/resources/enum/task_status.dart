import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

enum TaskStatus {
  pending(name: 'PENDING', color: AppColors.pendingColor),
  needClarification(name: 'NEED CLARIFICATION', color: AppColors.overdueColor),
  completed(name: 'COMPLETED', color: AppColors.confirmedColor);

  const TaskStatus({
    required this.name,
    required this.color,
  });

  final String name;
  final Color color;
}

extension TaskStatusConverter on String? {
  TaskStatus? toTaskStatus() =>
      TaskStatus.values.firstWhereOrNull((e) => e.name == this);
}
