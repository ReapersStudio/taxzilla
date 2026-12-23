// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'designation_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DesignationResponse _$DesignationResponseFromJson(Map<String, dynamic> json) =>
    DesignationResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : Designation.fromJson(json['data'] as Map<String, dynamic>),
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
