// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_site.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordSite _$PasswordSiteFromJson(Map<String, dynamic> json) => PasswordSite(
  id: json['_id'] as String,
  createdBy: json['createdBy'] == null
      ? null
      : BaseUser.fromJson(json['createdBy'] as Map<String, dynamic>),
  expiresInDays: (json['expiresInDays'] as num?)?.toInt(),
  isActive: json['isActive'] as bool?,
  title: json['title'] as String?,
  url: json['url'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  updatedBy: json['updatedBy'] == null
      ? null
      : BaseUser.fromJson(json['updatedBy'] as Map<String, dynamic>),
  favIcon: json['favIcon'] as String?,
);
