// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_tasks_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetTasksResponse _$GetTasksResponseFromJson(Map<String, dynamic> json) =>
    GetTasksResponse(
        data: json['data'] == null
            ? null
            : PaginatedResponse<Task>.fromJson(
                json['data'] as Map<String, dynamic>,
                (value) => Task.fromJson(value as Map<String, dynamic>),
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
