import 'package:json_annotation/json_annotation.dart';

part 'task_permission.g.dart';

@JsonSerializable()
class TaskPermission {
  bool? access;
  bool? activateTask;
  bool? createTask;
  bool? deactivateTask;
  bool? editAllTasks;
  bool? editOwnTasks;
  bool? viewAllTasks;
  bool? viewOwnTasks;

  TaskPermission({
    this.access,
    this.activateTask,
    this.createTask,
    this.deactivateTask,
    this.editAllTasks,
    this.editOwnTasks,
    this.viewAllTasks,
    this.viewOwnTasks,
  });

  factory TaskPermission.fromJson(Map<String, dynamic> json) =>
      _$TaskPermissionFromJson(json);
}
