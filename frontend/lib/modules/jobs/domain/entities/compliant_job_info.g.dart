// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compliant_job_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompliantJobInfo _$CompliantJobInfoFromJson(Map<String, dynamic> json) =>
    CompliantJobInfo(
      id: json['_id'] as String,
      account: json['account'] == null
          ? null
          : Account.fromJson(json['account'] as Map<String, dynamic>),
      service: json['service'] == null
          ? null
          : Service.fromJson(json['service'] as Map<String, dynamic>),
      serviceFor: json['serviceFor'] as String?,
      serviceRemark: json['serviceRemark'] as String?,
      startAt: json['startAt'] == null
          ? null
          : DateTime.parse(json['startAt'] as String),
      dueAt: json['dueAt'] == null
          ? null
          : DateTime.parse(json['dueAt'] as String),
      isCreated: json['isCreated'] as bool?,
      error: json['error'] as String?,
      createdJob: json['createdJob'] == null
          ? null
          : Job.fromJson(json['createdJob'] as Map<String, dynamic>),
    );
