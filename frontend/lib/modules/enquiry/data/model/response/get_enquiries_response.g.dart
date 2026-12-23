// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_enquiries_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetEnquiriesResponse _$GetEnquiriesResponseFromJson(
  Map<String, dynamic> json,
) =>
    GetEnquiriesResponse(
        message: json['message'],
        data: json['data'] == null
            ? null
            : Enquiries.fromJson(json['data'] as Map<String, dynamic>),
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
