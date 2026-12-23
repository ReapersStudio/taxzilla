// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_jobs_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetJobsResponse _$GetJobsResponseFromJson(Map<String, dynamic> json) =>
    GetJobsResponse(
        data: json['data'] == null
            ? null
            : PaginatedResponse<Job>.fromJson(
                json['data'] as Map<String, dynamic>,
                (value) => Job.fromJson(value as Map<String, dynamic>),
              ),
        message: json['message'],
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
