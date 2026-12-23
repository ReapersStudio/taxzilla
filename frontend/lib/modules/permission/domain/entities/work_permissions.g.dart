// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_permissions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkPermissions _$WorkPermissionsFromJson(Map<String, dynamic> json) =>
    WorkPermissions(
      job: json['job'] == null
          ? null
          : JobPermission.fromJson(json['job'] as Map<String, dynamic>),
      task: json['task'] == null
          ? null
          : TaskPermission.fromJson(json['task'] as Map<String, dynamic>),
    );
