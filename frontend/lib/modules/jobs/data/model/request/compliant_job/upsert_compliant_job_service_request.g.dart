// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upsert_compliant_job_service_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpsertCompliantJobServiceRequest _$UpsertCompliantJobServiceRequestFromJson(
  Map<String, dynamic> json,
) => UpsertCompliantJobServiceRequest(
  account: json['account'] as String?,
  service: json['service'] as String?,
  serviceFor: json['serviceFor'] as String?,
  serviceRemark: json['serviceRemark'] as String?,
  startAt: json['startAt'] == null
      ? null
      : DateTime.parse(json['startAt'] as String),
  dueAt: json['dueAt'] == null ? null : DateTime.parse(json['dueAt'] as String),
);

Map<String, dynamic> _$UpsertCompliantJobServiceRequestToJson(
  UpsertCompliantJobServiceRequest instance,
) => <String, dynamic>{
  'account': ?instance.account,
  'service': ?instance.service,
  'serviceFor': ?instance.serviceFor,
  'serviceRemark': ?instance.serviceRemark,
  'startAt': ?instance.startAt?.toIso8601String(),
  'dueAt': ?instance.dueAt?.toIso8601String(),
};
