// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_type_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VendorTypeResponse _$VendorTypeResponseFromJson(Map<String, dynamic> json) =>
    VendorTypeResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : VendorType.fromJson(json['data'] as Map<String, dynamic>),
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
