// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_branches_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetBranchesResponse _$GetBranchesResponseFromJson(Map<String, dynamic> json) =>
    GetBranchesResponse(
        message: json['message'],
        data: (json['data'] as List<dynamic>?)
            ?.map((e) => Branch.fromJson(e as Map<String, dynamic>))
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
