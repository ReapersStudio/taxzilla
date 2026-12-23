// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upsert_client_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpsertClientResponse _$UpsertClientResponseFromJson(
  Map<String, dynamic> json,
) =>
    UpsertClientResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : Client.fromJson(json['data'] as Map<String, dynamic>),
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
