import 'package:json_annotation/json_annotation.dart';

part 'job_permission.g.dart';

@JsonSerializable()
class JobPermission {
  bool? access;
  bool? createJob;
  bool? viewAllJobs;
  bool? viewOwnJobs;
  bool? editAllJobs;
  bool? editOwnJobs;
  bool? activateJob;
  bool? deactivateJob;

  JobPermission({
    this.access,
    this.activateJob,
    this.createJob,
    this.deactivateJob,
    this.editAllJobs,
    this.editOwnJobs,
    this.viewAllJobs,
    this.viewOwnJobs,
  });

  factory JobPermission.fromJson(Map<String, dynamic> json) =>
      _$JobPermissionFromJson(json);
}
