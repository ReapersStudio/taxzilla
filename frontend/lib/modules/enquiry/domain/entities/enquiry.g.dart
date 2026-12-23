// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enquiry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Enquiry _$EnquiryFromJson(Map<String, dynamic> json) => Enquiry(
  id: json['_id'] as String,
  account: json['account'] == null
      ? null
      : Account.fromJson(json['account'] as Map<String, dynamic>),
  agent: json['agent'] == null
      ? null
      : BaseUser.fromJson(json['agent'] as Map<String, dynamic>),
  service: json['service'] == null
      ? null
      : Service.fromJson(json['service'] as Map<String, dynamic>),
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  status: json['status'] as String?,
  cancelReason: json['cancelReason'] as String?,
  serviceFor: json['serviceFor'] as String?,
  serviceRemark: json['serviceRemark'] as String?,
  assignedTo: json['assignedTo'] == null
      ? null
      : BaseUser.fromJson(json['assignedTo'] as Map<String, dynamic>),
  notes: (json['notes'] as List<dynamic>?)
      ?.map((e) => Note.fromJson(e as Map<String, dynamic>))
      .toList(),
  followup: json['followup'] == null
      ? null
      : DateTime.parse(json['followup'] as String),
  enquiredOn: json['enquiredOn'] == null
      ? null
      : DateTime.parse(json['enquiredOn'] as String),
  enquiryId: json['enquiryId'] as String?,
  workPeriod: json['workPeriod'] == null
      ? null
      : WorkPeriod.fromJson(json['workPeriod'] as Map<String, dynamic>),
);
