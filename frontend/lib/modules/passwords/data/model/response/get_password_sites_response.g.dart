// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_password_sites_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPasswordSitesResponse _$GetPasswordSitesResponseFromJson(
  Map<String, dynamic> json,
) =>
    GetPasswordSitesResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : PasswordSitesData.fromJson(json['data'] as Map<String, dynamic>),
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
