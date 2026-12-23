// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'industries_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IndustryResponse _$IndustryResponseFromJson(Map<String, dynamic> json) =>
    IndustryResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : Industry.fromJson(json['data'] as Map<String, dynamic>),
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
