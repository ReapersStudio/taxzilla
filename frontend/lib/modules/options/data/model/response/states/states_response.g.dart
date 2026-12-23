// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'states_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StatesResponse _$StatesResponseFromJson(Map<String, dynamic> json) =>
    StatesResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : State.fromJson(json['data'] as Map<String, dynamic>),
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
