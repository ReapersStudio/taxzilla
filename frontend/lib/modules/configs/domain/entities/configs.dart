import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/job_status.dart';
import 'package:taxzilla_app/modules/configs/domain/entities/roles.dart';

part 'configs.g.dart';

@JsonSerializable()
class Configs {
  @JsonKey(name: '_id')
  String? id;

  DateTime? updatedAt;

  String? quoteOfTheDay;

  DateTime? createdAt;

  String? enquiriesPrefix;

  String? jobsPrefix;

  String? tasksPrefix;

  List<JobStatus>? tasksStatus;

  Roles? roles;

  Configs({
    this.id,
    this.updatedAt,
    this.quoteOfTheDay,
    this.createdAt,
    this.enquiriesPrefix,
    this.jobsPrefix,
    this.roles,
    this.tasksPrefix,
  });

  factory Configs.fromJson(Map<String, dynamic> json) =>
      _$ConfigsFromJson(json);
}
