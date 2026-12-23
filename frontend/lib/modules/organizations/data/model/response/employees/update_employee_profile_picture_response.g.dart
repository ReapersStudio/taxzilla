// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_employee_profile_picture_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateEmployeeProfilePictureResponse
_$UpdateEmployeeProfilePictureResponseFromJson(Map<String, dynamic> json) =>
    UpdateEmployeeProfilePictureResponse(
      message: json['message'],
      status: $enumDecodeNullable(_$StatusEnumMap, json['status']),
      data: json['data'],
    )..error = json['error'] as String?;

const _$StatusEnumMap = {
  Status.success: 'success',
  Status.failure: 'failure',
  Status.permissionDenied: 'permissionDenied',
  Status.conflict: 'conflict',
  Status.none: 'none',
};
