// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Job _$JobFromJson(Map<String, dynamic> json) => Job(
  id: json['_id'] as String,
  account: json['account'] == null
      ? null
      : Account.fromJson(json['account'] as Map<String, dynamic>),
  agent: json['agent'] == null
      ? null
      : BaseUser.fromJson(json['agent'] as Map<String, dynamic>),
  assignedTo: (json['assignedTo'] as List<dynamic>?)
      ?.map((e) => BaseUser.fromJson(e as Map<String, dynamic>))
      .toList(),
  branch: json['branch'] as String?,
  canRecur: json['canRecur'] as bool?,
  cancelledReason: json['cancelledReason'] as String?,
  cancelInfo: json['cancelInfo'] == null
      ? null
      : CancelJobInfo.fromJson(json['cancelInfo'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
  cro: json['cro'] == null
      ? null
      : BaseUser.fromJson(json['cro'] as Map<String, dynamic>),
  docFolder: json['docFolder'] as String?,
  documentStatus: json['documentStatus'] as String?,
  dueAt: json['dueAt'] == null ? null : DateTime.parse(json['dueAt'] as String),
  dueRecurrence: json['dueRecurrence'] == null
      ? null
      : RecurAt.fromJson(json['dueRecurrence'] as Map<String, dynamic>),
  endAt: json['endAt'] == null ? null : DateTime.parse(json['endAt'] as String),
  isActive: json['isActive'] as bool?,
  isRecurred: json['isRecurred'] as bool?,
  jobId: json['jobId'] as String?,
  name: json['name'] as String?,
  nextOccurrence: json['nextOccurrence'] == null
      ? null
      : DateTime.parse(json['nextOccurrence'] as String),
  nextOccurrenceDueAt: json['nextOccurrenceDueAt'] == null
      ? null
      : DateTime.parse(json['nextOccurrenceDueAt'] as String),
  notes: (json['notes'] as List<dynamic>?)
      ?.map((e) => Note.fromJson(e as Map<String, dynamic>))
      .toList(),
  parent: json['parent'] == null
      ? null
      : Job.fromJson(json['parent'] as Map<String, dynamic>),
  paymentStatus: json['paymentStatus'] as String?,
  periodRemark: json['periodRemark'] as String?,
  priority: json['priority'] as String?,
  process: json['process'] == null
      ? null
      : Process.fromJson(json['process'] as Map<String, dynamic>),
  recurrence: json['recurrence'] == null
      ? null
      : RecurAt.fromJson(json['recurrence'] as Map<String, dynamic>),
  repeatType: json['repeatType'] as String?,
  service: json['service'] == null
      ? null
      : Service.fromJson(json['service'] as Map<String, dynamic>),
  serviceFor: json['serviceFor'] as String?,
  serviceRemark: json['serviceRemark'] as String?,
  startAt: json['startAt'] == null
      ? null
      : DateTime.parse(json['startAt'] as String),
  status: json['status'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);
