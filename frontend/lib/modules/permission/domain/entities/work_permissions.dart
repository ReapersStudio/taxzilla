import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/job_permission.dart';
import 'package:taxzilla_app/modules/permission/domain/entities/task_permission.dart';

part 'work_permissions.g.dart';

@JsonSerializable()
class WorkPermissions {
  JobPermission? job;
  TaskPermission? task;

  WorkPermissions({
    this.job,
    this.task,
  });

  factory WorkPermissions.fromJson(Map<String, dynamic> json) =>
      _$WorkPermissionsFromJson(json);
}
