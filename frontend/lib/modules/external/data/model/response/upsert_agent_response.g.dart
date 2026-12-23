// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upsert_agent_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpsertAgentResponse _$UpsertAgentResponseFromJson(Map<String, dynamic> json) =>
    UpsertAgentResponse(message: json['message'], data: json['data'])
      ..status = $enumDecodeNullable(_$StatusEnumMap, json['status'])
      ..error = json['error'] as String?;

const _$StatusEnumMap = {
  Status.success: 'success',
  Status.failure: 'failure',
  Status.permissionDenied: 'permissionDenied',
  Status.conflict: 'conflict',
  Status.none: 'none',
};
