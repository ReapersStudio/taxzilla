// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_job_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateJobRequest _$CreateJobRequestFromJson(Map<String, dynamic> json) =>
    CreateJobRequest(
      jobStatus: json['jobStatus'] as String?,
      jobId: json['jobId'] as String?,
      account: json['account'] as String?,
      agent: json['agent'] as String?,
      canRecur: json['canRecur'] as bool?,
      cro: json['cro'] as String?,
      vertical: json['vertical'] as String?,
      service: json['service'] as String?,
      name: json['name'] as String?,
      nextOccurrence: json['nextOccurrence'] == null
          ? null
          : DateTime.parse(json['nextOccurrence'] as String),
      nextOccurrenceDueAt: json['nextOccurrenceDueAt'] == null
          ? null
          : DateTime.parse(json['nextOccurrenceDueAt'] as String),
      serviceFor: json['serviceFor'] as String?,
      serviceRemark: json['serviceRemark'] as String?,
      periodRemark: json['periodRemark'] as String?,
      assignedTo: json['assignedTo'] as String?,
      dueAt: json['dueAt'] == null
          ? null
          : DateTime.parse(json['dueAt'] as String),
      startAt: json['startAt'] == null
          ? null
          : DateTime.parse(json['startAt'] as String),
      recurrence: json['recurrence'] == null
          ? null
          : RecurAt.fromJson(json['recurrence'] as Map<String, dynamic>),
      branch: json['branch'] as String?,
      repeatType: json['repeatType'] as String?,
      documentStatus: json['documentStatus'] as String?,
      paymentStatus: json['paymentStatus'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$CreateJobRequestToJson(CreateJobRequest instance) =>
    <String, dynamic>{
      'jobStatus': ?instance.jobStatus,
      'jobId': ?instance.jobId,
      'agent': ?instance.agent,
      'account': ?instance.account,
      'assignedTo': ?instance.assignedTo,
      'canRecur': ?instance.canRecur,
      'cro': ?instance.cro,
      'vertical': ?instance.vertical,
      'service': ?instance.service,
      'name': ?instance.name,
      'nextOccurrence': ?instance.nextOccurrence?.toIso8601String(),
      'nextOccurrenceDueAt': ?instance.nextOccurrenceDueAt?.toIso8601String(),
      'serviceFor': ?instance.serviceFor,
      'serviceRemark': ?instance.serviceRemark,
      'periodRemark': ?instance.periodRemark,
      'startAt': ?instance.startAt?.toIso8601String(),
      'dueAt': ?instance.dueAt?.toIso8601String(),
      'recurrence': ?instance.recurrence?.toJson(),
      'branch': ?instance.branch,
      'repeatType': ?instance.repeatType,
      'documentStatus': ?instance.documentStatus,
      'paymentStatus': ?instance.paymentStatus,
      'status': ?instance.status,
    };
