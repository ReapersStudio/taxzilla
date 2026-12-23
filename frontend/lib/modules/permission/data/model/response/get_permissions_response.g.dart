// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_permissions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPermissionsResponse _$GetPermissionsResponseFromJson(
  Map<String, dynamic> json,
) =>
    GetPermissionsResponse(
        data: json['data'] == null
            ? null
            : Permissions.fromJson(json['data'] as Map<String, dynamic>),
        message: json['message'],
      )
      ..status = $enumDecodeNullable(_$StatusEnumMap, json['status'])
      ..error = json['error'] as String?;

const _$StatusEnumMap = {
  Status.success: 'success',
  Status.failure: 'failure',
  Status.permissionDenied: 'permissionDenied',
  Status.conflict: 'conflict',
  Status.none: 'none',
};
