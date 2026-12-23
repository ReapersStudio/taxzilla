// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'process.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Process _$ProcessFromJson(Map<String, dynamic> json) => Process(
  assignType: json['assignType'] as String?,
  assignTo: json['assignTo'] == null
      ? null
      : BaseUser.fromJson(json['assignTo'] as Map<String, dynamic>),
  croBasedAssignTo: (json['croBasedAssignTo'] as List<dynamic>?)
      ?.map((e) => CroBasedAssignTo.fromJson(e as Map<String, dynamic>))
      .toList(),
  name: json['name'] as String?,
  dueAt: json['dueAt'] == null
      ? null
      : RecurAt.fromJson(json['dueAt'] as Map<String, dynamic>),
);
