// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_vendor_type_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetVendorTypeResponse _$GetVendorTypeResponseFromJson(
  Map<String, dynamic> json,
) =>
    GetVendorTypeResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : VendorTypeData.fromJson(json['data'] as Map<String, dynamic>),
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
