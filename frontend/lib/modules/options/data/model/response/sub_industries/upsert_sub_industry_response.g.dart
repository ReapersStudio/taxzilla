// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upsert_sub_industry_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpsertSubIndustryResponse _$UpsertSubIndustryResponseFromJson(
  Map<String, dynamic> json,
) => UpsertSubIndustryResponse(message: json['message'], data: json['data'])
  ..status = $enumDecodeNullable(_$StatusEnumMap, json['status'])
  ..error = json['error'] as String?;

const _$StatusEnumMap = {
  Status.success: 'success',
  Status.failure: 'failure',
  Status.permissionDenied: 'permissionDenied',
  Status.conflict: 'conflict',
  Status.none: 'none',
};
