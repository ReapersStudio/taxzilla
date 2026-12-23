import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/create_job_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/update_job_status_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/jobs_repository.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/job_status.dart';
import 'package:taxzilla_app/modules/jobs/domain/usecases/jobs_usecase.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

class JobsUsecaseImpl implements JobsUsecase {
  final JobsRepository _operationalJobsRepository;

  JobsUsecaseImpl(this._operationalJobsRepository);

  @override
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
  }) async {
    CreateJobRequest request = CreateJobRequest(
      account: accountId,
      jobId: jobId,
      vertical: verticalId,
      service: serviceId,
      name: name,
      dueAt: dueAt,
      startAt: startAt,
      jobStatus: JobStatus.draft.id,
      serviceFor: serviceFor,
      serviceRemark: serviceRemark,
      periodRemark: periodRemark,
      assignedTo: assignedTo,
      recurrence: recurrence,
      branch: branch,
      repeatType: repeatType?.id,
      canRecur: canRecur,
      documentStatus: documentStatus,
      paymentStatus: paymentStatus,
      status: status,
    );

    return await _operationalJobsRepository.createJob(request: request);
  }

  @override
  Future<DataResponse<Job>> getJobById(String id) async {
    return await _operationalJobsRepository.getJobById(id);
  }

  @override
  Future<DataResponse<Job>> activateJob(String id) async {
    return await _operationalJobsRepository.activateJob(id);
  }

  @override
  Future<DataResponse<Job>> deactivateJob(String id) async {
    return await _operationalJobsRepository.deactivateJob(id);
  }

  @override
  Future<DataResponse<PaginatedResponse<Job>>> getJobs({
    int? limit,
    int? page,
    bool? isActive,
    String? sortBy,
    String? sortOrder,
    String? assignedTo,
  }) async {
    return await _operationalJobsRepository.getJobs(
      limit: limit,
      page: page,
      isActive: isActive,
      sortBy: sortBy,
      sortOrder: sortOrder,
      assignedTo: assignedTo,
    );
  }

  @override
  Future<DataResponse> addNote(
      {required String jobId, required String note}) async {
    AddNoteRequest request = AddNoteRequest(note: note);

    return await _operationalJobsRepository.addNote(
        id: jobId, request: request);
  }

  @override
  Future<DataResponse<Job>> updateJobStatus(
      {required String jobId, String? reason, required String status}) async {
    UpdateJobStatusRequest request =
        UpdateJobStatusRequest(status: status, reason: reason);

    return await _operationalJobsRepository.updateJobStatus(
        id: jobId, request: request);
  }

  @override
  Future<DataResponse> updateJob({
    required String jobId,
    String? assignedTo,
    String? serviceId,
    String? accountId,
    String? name,
    String? serviceFor,
    JobStatus? jobStatus,
  }) async {
    CreateJobRequest request = CreateJobRequest(
      account: accountId,
      service: serviceId,
      name: name,
      jobStatus: jobStatus?.id,
      assignedTo: assignedTo,
      serviceFor: serviceFor,
    );

    return await _operationalJobsRepository.updateJob(
        request: request, jobId: jobId);
  }
}
