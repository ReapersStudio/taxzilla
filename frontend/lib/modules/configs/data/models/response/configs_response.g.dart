// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configs_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfigsResponse _$ConfigsResponseFromJson(Map<String, dynamic> json) =>
    ConfigsResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : Configs.fromJson(json['data'] as Map<String, dynamic>),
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
