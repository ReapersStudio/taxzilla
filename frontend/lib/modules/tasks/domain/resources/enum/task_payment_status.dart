import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

enum TaskPaymentStatus {
  unpaid(id: 'unpaid', name: 'Unpaid', color: AppColors.overdueColor),
  paid(id: 'paid', name: 'Paid', color: AppColors.confirmedColor),
  later(id: 'later', name: 'Later', color: AppColors.pendingColor);

  const TaskPaymentStatus({
    required this.id,
    required this.name,
    required this.color,
  });

  final String name;
  final String id;
  final Color color;
}

extension TaskPaymentStatusConverter on String? {
  TaskPaymentStatus? get toTaskPaymentStatus => TaskPaymentStatus.values
      .firstWhereOrNull((e) => e.id == this?.toLowerCase());
}
