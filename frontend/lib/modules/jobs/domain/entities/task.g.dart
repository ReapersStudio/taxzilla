// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Task _$TaskFromJson(Map<String, dynamic> json) => Task(
  id: json['_id'] as String,
  assignedTo: (json['assignedTo'] as List<dynamic>?)
      ?.map((e) => BaseUser.fromJson(e as Map<String, dynamic>))
      .toList(),
  branch: json['branch'] as String?,
  cancelledReason: json['cancelledReason'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
  deactivateReason: json['deactivateReason'] as String?,
  docFolder: json['docFolder'] as String?,
  dueAt: json['dueAt'] == null ? null : DateTime.parse(json['dueAt'] as String),
  dueRecurrence: json['dueRecurrence'] == null
      ? null
      : RecurAt.fromJson(json['dueRecurrence'] as Map<String, dynamic>),
  endAt: json['endAt'] == null ? null : DateTime.parse(json['endAt'] as String),
  isActive: json['isActive'] as bool?,
  isRecurred: json['isRecurred'] as bool?,
  name: json['name'] as String?,
  nextOccurrence: json['nextOccurrence'] == null
      ? null
      : DateTime.parse(json['nextOccurrence'] as String),
  notes: (json['notes'] as List<dynamic>?)
      ?.map((e) => Note.fromJson(e as Map<String, dynamic>))
      .toList(),
  parent: json['parent'] as String?,
  priority: json['priority'] as String?,
  recurrence: json['recurrence'] == null
      ? null
      : RecurAt.fromJson(json['recurrence'] as Map<String, dynamic>),
  repeatType: json['repeatType'] as String?,
  reportingTo: json['reportingTo'] == null
      ? null
      : BaseUser.fromJson(json['reportingTo'] as Map<String, dynamic>),
  startAt: json['startAt'] == null
      ? null
      : DateTime.parse(json['startAt'] as String),
  status: json['status'] as String?,
  taskId: json['taskId'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);
