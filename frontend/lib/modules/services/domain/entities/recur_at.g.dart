// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recur_at.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecurAt _$RecurAtFromJson(Map<String, dynamic> json) => RecurAt(
  type: json['type'] as String?,
  interval: (json['interval'] as num?)?.toInt(),
  dayOfWeek: (json['dayOfWeek'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  dayOfMonth: (json['dayOfMonth'] as num?)?.toInt(),
  dayOfYear: (json['dayOfYear'] as num?)?.toInt(),
  day: json['day'] == null ? null : DateTime.parse(json['day'] as String),
  monthOfYear: (json['monthOfYear'] as num?)?.toInt(),
  weekOfMonth: (json['weekOfMonth'] as num?)?.toInt(),
  monthOfHalfYearly: (json['monthOfHalfYearly'] as num?)?.toInt(),
  monthOfQuarter: (json['monthOfQuarter'] as num?)?.toInt(),
);
