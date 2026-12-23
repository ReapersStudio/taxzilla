import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

enum RevertStatus {
  pending(id: 'pending', name: 'Pending', color: AppColors.overdueColor),
  approved(id: 'approved', name: 'Approved', color: AppColors.confirmedColor),
  rejected(id: 'rejected', name: 'Rejected', color: AppColors.overdueColor);

  const RevertStatus(
      {required this.id, required this.name, required this.color});

  final String name;
  final String id;
  final Color color;
}

extension RevertStatusConverter on String? {
  RevertStatus? get toRevertStatus => RevertStatus.values
      .firstWhereOrNull((e) => e.id.toLowerCase() == this?.toLowerCase());
}
