// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'by.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

By _$ByFromJson(Map<String, dynamic> json) => By(
  id: json['_id'] as String,
  name: json['name'] == null
      ? null
      : Name.fromJson(json['name'] as Map<String, dynamic>),
  profilePicture: json['profilePicture'] as String?,
);
