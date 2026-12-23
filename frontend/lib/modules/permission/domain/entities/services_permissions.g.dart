// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'services_permissions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ServicesPermissions _$ServicesPermissionsFromJson(Map<String, dynamic> json) =>
    ServicesPermissions(
      service: json['service'] == null
          ? null
          : ServicePermission.fromJson(json['service'] as Map<String, dynamic>),
      vertical: json['vertical'] == null
          ? null
          : VerticalPermission.fromJson(
              json['vertical'] as Map<String, dynamic>,
            ),
    );
