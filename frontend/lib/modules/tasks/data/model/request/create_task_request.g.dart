// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_task_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateTaskRequest _$CreateTaskRequestFromJson(
  Map<String, dynamic> json,
) => CreateTaskRequest(
  name: json['name'] as String,
  repeatType: json['repeatType'] as String,
  assignedTo: (json['assignedTo'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  endAt: json['endAt'] == null ? null : DateTime.parse(json['endAt'] as String),
  startAt: json['startAt'] == null
      ? null
      : DateTime.parse(json['startAt'] as String),
  recurrence: json['recurrence'] == null
      ? null
      : RecurAt.fromJson(json['recurrence'] as Map<String, dynamic>),
  branch: json['branch'] as String?,
  dueAt: json['dueAt'] == null ? null : DateTime.parse(json['dueAt'] as String),
  dueRecurrence: json['dueRecurrence'] == null
      ? null
      : RecurAt.fromJson(json['dueRecurrence'] as Map<String, dynamic>),
  parent: json['parent'] as String?,
  reportingTo: json['reportingTo'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$CreateTaskRequestToJson(CreateTaskRequest instance) =>
    <String, dynamic>{
      'assignedTo': ?instance.assignedTo,
      'branch': ?instance.branch,
      'dueAt': ?instance.dueAt?.toIso8601String(),
      'dueRecurrence': ?instance.dueRecurrence?.toJson(),
      'endAt': ?instance.endAt?.toIso8601String(),
      'name': instance.name,
      'parent': ?instance.parent,
      'recurrence': ?instance.recurrence?.toJson(),
      'repeatType': instance.repeatType,
      'reportingTo': ?instance.reportingTo,
      'startAt': ?instance.startAt?.toIso8601String(),
      'status': ?instance.status,
    };
