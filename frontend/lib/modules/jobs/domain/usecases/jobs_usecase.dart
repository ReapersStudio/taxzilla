import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/job_status.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

abstract class JobsUsecase {
  Future<DataResponse<PaginatedResponse<Job>>> getJobs({
    int? limit,
    int? page,
    bool? isActive,
    String? sortBy,
    String? sortOrder,
    String? assignedTo,
  });

  Future<DataResponse<Job>> getJobById(String id);

  Future<DataResponse<Job>> activateJob(String id);

  Future<DataResponse<Job>> deactivateJob(String id);

  Future<DataResponse> createJob({
    String? jobId,
    String? verticalId,
    String? serviceId,
    String? accountId,
    String? assignedTo,
    String? name,
    String? serviceFor,
    String? serviceRemark,
    String? periodRemark,
    DateTime? startAt,
    DateTime? dueAt,
    RecurAt? recurrence,
    String? branch,
    RepeatType? repeatType,
    bool? canRecur,
    String? documentStatus,
    String? paymentStatus,
    String? status,
  });

  Future<DataResponse> updateJob({
    required String jobId,
    JobStatus? jobStatus,
    String? assignedTo,
    String? serviceId,
    String? accountId,
    String? name,
    String? serviceFor,
  });

  Future<DataResponse> addNote({
    required String jobId,
    required String note,
  });

  Future<DataResponse> updateJobStatus({
    required String jobId,
    required String status,
    String? reason,
  });
}
