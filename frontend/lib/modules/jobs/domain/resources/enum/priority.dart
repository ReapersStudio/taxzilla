import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';

enum Priority {
  high(
    id: 'high',
    name: 'High',
    color: Colors.yellow,
    icon: AppAssets.highIcon,
  ),
  medium(
    id: 'medium',
    name: 'Medium',
    color: Colors.blue,
    icon: AppAssets.mediumIcon,
  ),
  low(
    id: 'low',
    name: 'Low',
    color: Colors.orange,
    icon: AppAssets.lowIcon,
  );

  const Priority({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
  });

  final String id;
  final String name;
  final String icon;
  final Color color;
}

extension PriorityConvertor on String? {
  Priority? toPriority() => this == null
      ? null
      : Priority.values.firstWhereOrNull((e) => e.id == this);
}
