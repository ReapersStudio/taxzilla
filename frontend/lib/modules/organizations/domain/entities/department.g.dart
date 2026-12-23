// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'department.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Department _$DepartmentFromJson(Map<String, dynamic> json) => Department(
  id: json['_id'] as String,
  name: json['name'] as String?,
  description: json['description'] as String?,
  code: json['code'] as String?,
  isActive: json['isActive'] as bool?,
  createdAt: json['createdAt'] as String?,
  updatedAt: json['updatedAt'] as String?,
  totalEmployees: (json['totalEmployees'] as num?)?.toInt(),
);
