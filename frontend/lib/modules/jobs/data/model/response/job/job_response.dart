import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'job_response.g.dart';

@JsonSerializable()
class JobResponse extends DataResponse<Job> {
  JobResponse({
    super.data,
    super.message,
  });

  factory JobResponse.fromJson(Map<String, dynamic> json) =>
      _$JobResponseFromJson(json);
}
