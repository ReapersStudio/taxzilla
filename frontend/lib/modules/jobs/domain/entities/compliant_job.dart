import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job_info.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';

part 'compliant_job.g.dart';

@JsonSerializable()
class CompliantJob {
  @JsonKey(name: '_id')
  String id;
  List<CompliantJobInfo>? jobs;
  Job? createdFrom;
  bool? isCompleted;
  BaseUser? updatedBy;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  CompliantJob({
    required this.id,
    this.jobs,
    this.createdFrom,
    this.isCompleted,
    this.updatedBy,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory CompliantJob.fromJson(Map<String, dynamic> json) =>
      _$CompliantJobFromJson(json);
}
