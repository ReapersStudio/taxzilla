// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upsert_vendors_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpsertVendorResponse _$UpsertVendorResponseFromJson(
  Map<String, dynamic> json,
) => UpsertVendorResponse(data: json['data'], message: json['message'])
  ..status = $enumDecodeNullable(_$StatusEnumMap, json['status'])
  ..error = json['error'] as String?;

const _$StatusEnumMap = {
  Status.success: 'success',
  Status.failure: 'failure',
  Status.permissionDenied: 'permissionDenied',
  Status.conflict: 'conflict',
  Status.none: 'none',
};
