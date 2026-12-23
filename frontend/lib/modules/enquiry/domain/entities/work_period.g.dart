// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_period.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkPeriod _$WorkPeriodFromJson(Map<String, dynamic> json) => WorkPeriod(
  startAt: json['startAt'] == null
      ? null
      : DateTime.parse(json['startAt'] as String),
  endAt: json['endAt'] == null ? null : DateTime.parse(json['endAt'] as String),
);
