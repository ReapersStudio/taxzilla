// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vertical.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vertical _$VerticalFromJson(Map<String, dynamic> json) => Vertical(
  id: json['_id'] as String,
  name: json['name'] as String?,
  isActive: json['isActive'] as bool?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);
