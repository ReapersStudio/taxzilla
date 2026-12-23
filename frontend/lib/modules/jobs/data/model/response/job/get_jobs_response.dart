import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/data/models/status.dart';

part 'get_jobs_response.g.dart';

@JsonSerializable()
class GetJobsResponse extends DataResponse<PaginatedResponse<Job>> {
  GetJobsResponse({
    super.data,
    super.message,
  });

  factory GetJobsResponse.fromJson(Map<String, dynamic> json) =>
      _$GetJobsResponseFromJson(json);
}
