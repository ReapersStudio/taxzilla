// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sub_industry_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubIndustryResponse _$SubIndustryResponseFromJson(Map<String, dynamic> json) =>
    SubIndustryResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : SubIndustry.fromJson(json['data'] as Map<String, dynamic>),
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
