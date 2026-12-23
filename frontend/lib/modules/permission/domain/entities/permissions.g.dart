// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permissions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Permissions _$PermissionsFromJson(Map<String, dynamic> json) => Permissions(
  id: json['_id'] as String?,
  organization: json['organization'] == null
      ? null
      : OrganizationPermissions.fromJson(
          json['organization'] as Map<String, dynamic>,
        ),
  services: json['services'] == null
      ? null
      : ServicesPermissions.fromJson(json['services'] as Map<String, dynamic>),
  clients: json['clients'] == null
      ? null
      : ClientsPermission.fromJson(json['clients'] as Map<String, dynamic>),
  external: json['external'] == null
      ? null
      : ExternalPermission.fromJson(json['external'] as Map<String, dynamic>),
  options: json['options'] == null
      ? null
      : OptionsPermission.fromJson(json['options'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  sales: json['sales'] == null
      ? null
      : SalesPermissions.fromJson(json['sales'] as Map<String, dynamic>),
  work: json['work'] == null
      ? null
      : WorkPermissions.fromJson(json['work'] as Map<String, dynamic>),
);
