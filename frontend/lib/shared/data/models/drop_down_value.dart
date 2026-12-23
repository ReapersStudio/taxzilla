import 'package:flutter/material.dart';
import 'package:taxzilla_app/modules/auth/domain/resources/enum/user_type.dart';

class LabeledDropdownValue {
  final String id;
  final String? name;
  final String? info;
  final String? profile;
  final String? icon;
  final UserType? userType;

  /// For Account Dropdown
  final IconData? iconData;

  LabeledDropdownValue({
    required this.id,
    this.name,
    this.info,
    this.profile,
    this.icon,
    this.userType,
    this.iconData,
  });
}
