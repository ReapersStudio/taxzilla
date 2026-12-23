import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/create_job_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/update_job_status_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

abstract class JobsRepository {
  Future<DataResponse<PaginatedResponse<Job>>> getJobs({
    int? limit,
    int? page,
    bool? isActive,
    String? sortBy,
    String? sortOrder,
    String? assignedTo,
  });

  Future<DataResponse<Job>> getJobById(String id);

  Future<DataResponse<Job>> createJob({required CreateJobRequest request});

  Future<DataResponse<Job>> updateJob(
      {required CreateJobRequest request, required String jobId});

  Future<DataResponse> addNote(
      {required String id, required AddNoteRequest request});

  Future<DataResponse<Job>> activateJob(String id);

  Future<DataResponse<Job>> deactivateJob(String id);

  Future<DataResponse<Job>> updateJobStatus(
      {required String id, required UpdateJobStatusRequest request});
}
