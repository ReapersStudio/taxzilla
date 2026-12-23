import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

enum EnquiryStatus {
  pending(
    id: 'pending',
    name: 'Pending',
    color: AppColors.pendingColor,
    icon: AppAssets.pending,
  ),
  overdue(
    id: 'overdue',
    name: 'Overdue',
    color: AppColors.overdueColor,
    icon: AppAssets.overdue,
  ),
  ongoing(
    id: 'ongoing',
    name: 'Ongoing',
    color: AppColors.confirmedColor,
    icon: AppAssets.confirmed,
  ),
  cancel(
    id: 'cancelled',
    name: 'Cancelled',
    color: AppColors.errorColor,
    icon: AppAssets.closed,
  );

  const EnquiryStatus({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
  });

  final String id;
  final String name;
  final Color color;
  final String icon;
}

extension EnquiryStatusConvertor on String? {
  EnquiryStatus? get toEnquiryStatus => this == null
      ? null
      : EnquiryStatus.values.firstWhereOrNull((e) => e.id == this);
}

extension EnquiryStatusIdConvertor on EnquiryStatus? {
  String? get getId => this == null
      ? null
      : this == EnquiryStatus.pending
          ? '${EnquiryStatus.pending.id},${EnquiryStatus.overdue.id}'
          : this!.id;

  bool get needReason =>
      this != null &&
      (this != EnquiryStatus.ongoing && this != EnquiryStatus.pending);
}

List<EnquiryStatus> get enquiryStatusList {
  return EnquiryStatus.values.where((e) => e != EnquiryStatus.overdue).toList();
}
