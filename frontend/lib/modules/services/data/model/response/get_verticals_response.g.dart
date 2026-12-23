// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_verticals_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetVerticalsResponse _$GetVerticalsResponseFromJson(
  Map<String, dynamic> json,
) =>
    GetVerticalsResponse(
        message: json['message'],
        data: (json['data'] as List<dynamic>?)
            ?.map((e) => Vertical.fromJson(e as Map<String, dynamic>))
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
