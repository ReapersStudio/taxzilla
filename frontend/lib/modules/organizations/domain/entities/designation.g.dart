// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'designation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Designation _$DesignationFromJson(Map<String, dynamic> json) => Designation(
  id: json['_id'] as String,
  name: json['name'] as String?,
  isActive: json['isActive'] as bool?,
  permissions: json['permissions'] == null
      ? null
      : Permissions.fromJson(json['permissions'] as Map<String, dynamic>),
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  totalEmployees: (json['totalEmployees'] as num?)?.toInt(),
);
