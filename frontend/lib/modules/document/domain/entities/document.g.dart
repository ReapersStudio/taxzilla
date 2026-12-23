// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Document _$DocumentFromJson(Map<String, dynamic> json) => Document(
  id: json['_id'] as String,
  name: json['name'] as String?,
  parent: json['parent'] as String?,
  account: json['account'] as String?,
  security: json['security'] as String?,
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
  docType: json['docType'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  description: json['description'] as String?,
  fileSize: (json['fileSize'] as num?)?.toInt(),
  fileType: json['fileType'] as String?,
  review: json['review'] == null
      ? null
      : Review.fromJson(json['review'] as Map<String, dynamic>),
);
