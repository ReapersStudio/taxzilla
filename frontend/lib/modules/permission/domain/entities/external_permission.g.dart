// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'external_permission.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ExternalPermission _$ExternalPermissionFromJson(Map<String, dynamic> json) =>
    ExternalPermission(
      agent: json['agent'] == null
          ? null
          : AgentPermission.fromJson(json['agent'] as Map<String, dynamic>),
      vendor: json['vendor'] == null
          ? null
          : VendorPermission.fromJson(json['vendor'] as Map<String, dynamic>),
    );
