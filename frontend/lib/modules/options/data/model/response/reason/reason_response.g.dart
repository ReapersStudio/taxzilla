// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reason_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReasonResponse _$ReasonResponseFromJson(Map<String, dynamic> json) =>
    ReasonResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : Reason.fromJson(json['data'] as Map<String, dynamic>),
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
