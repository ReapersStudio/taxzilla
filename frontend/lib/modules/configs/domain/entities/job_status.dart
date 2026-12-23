import 'package:json_annotation/json_annotation.dart';

part 'job_status.g.dart';

@JsonSerializable()
class JobStatus {
  @JsonKey(name: '_id')
  String id;
  String name;
  bool isMutable;
  bool? isActive;
  String? color;

  JobStatus({
    required this.id,
    required this.name,
    this.isActive,
    this.isMutable = true,
    this.color,
  });

  factory JobStatus.fromJson(Map<String, dynamic> json) =>
      _$JobStatusFromJson(json);
}
