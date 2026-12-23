// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_site_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordSiteResponse _$PasswordSiteResponseFromJson(
  Map<String, dynamic> json,
) =>
    PasswordSiteResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : PasswordSite.fromJson(json['data'] as Map<String, dynamic>),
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
