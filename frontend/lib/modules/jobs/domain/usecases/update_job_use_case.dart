import 'package:taxzilla_app/modules/jobs/data/model/request/job/create_job_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/jobs_repository.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class UpdateJobUseCase {
  final JobsRepository _jobsRepository;

  UpdateJobUseCase(this._jobsRepository);

  Future<DataResponse<Job>> call({
    required String jobId,
    String? jobStatus,
    String? agent,
    String? account,
    String? assignedTo,
    bool? canRecur,
    String? cro,
    String? vertical,
    String? service,
    String? name,
    String? serviceFor,
    String? serviceRemark,
    DateTime? startAt,
    RecurAt? recurrence,
    String? branch,
    String? repeatType,
    String? documentStatus,
    String? paymentStatus,
    String? status,
    DateTime? nextOccurrence,
    DateTime? nextOccurrenceDueAt,
  }) async {
    return await _jobsRepository.updateJob(
      jobId: jobId,
      request: CreateJobRequest(
        jobStatus: jobStatus,
        account: account,
        agent: agent,
        assignedTo: assignedTo,
        service: service,
        name: name,
        serviceFor: serviceFor,
        branch: branch,
        serviceRemark: serviceRemark,
        canRecur: canRecur,
        cro: cro,
        startAt: startAt,
        documentStatus: documentStatus,
        paymentStatus: paymentStatus,
        status: status,
        recurrence: recurrence,
        repeatType: repeatType,
        vertical: vertical,
        nextOccurrence: nextOccurrence,
        nextOccurrenceDueAt: nextOccurrenceDueAt,
      ),
    );
  }
}
