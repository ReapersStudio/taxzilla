// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_reasons_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetReasonsResponse _$GetReasonsResponseFromJson(Map<String, dynamic> json) =>
    GetReasonsResponse(
        message: json['message'],
        data: (json['data'] as List<dynamic>?)
            ?.map((e) => Reason.fromJson(e as Map<String, dynamic>))
            .toList(),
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
