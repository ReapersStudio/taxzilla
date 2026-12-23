// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_industry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubIndustry _$SubIndustryFromJson(Map<String, dynamic> json) => SubIndustry(
  id: json['_id'] as String,
  name: json['name'] as String?,
  industry: json['industry'] == null
      ? null
      : Industry.fromJson(json['industry'] as Map<String, dynamic>),
  isActive: json['isActive'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);
