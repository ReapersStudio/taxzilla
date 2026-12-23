// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'compliant_job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompliantJob _$CompliantJobFromJson(Map<String, dynamic> json) => CompliantJob(
  id: json['_id'] as String,
  jobs: (json['jobs'] as List<dynamic>?)
      ?.map((e) => CompliantJobInfo.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdFrom: json['createdFrom'] == null
      ? null
      : Job.fromJson(json['createdFrom'] as Map<String, dynamic>),
  isCompleted: json['isCompleted'] as bool?,
  updatedBy: json['updatedBy'] == null
      ? null
      : BaseUser.fromJson(json['updatedBy'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);
