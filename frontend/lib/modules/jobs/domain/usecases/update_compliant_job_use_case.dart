/*
 * Copyright (c) 2025.
 */
import 'package:taxzilla_app/modules/jobs/data/model/request/compliant_job/upsert_compliant_job_service_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/compliant_jobs_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class UpdateCompliantJobUseCase {
  final CompliantJobsRepository _compliantJobsRepository;

  UpdateCompliantJobUseCase(this._compliantJobsRepository);

  Future<DataResponse<CompliantJob>> call({
    required String jobId,
    required String compliantJobId,
    required UpsertCompliantJobServiceRequest request,
  }) async {
    return await _compliantJobsRepository.updateCompliantJob(
      jobId,
      compliantJobId,
      request: request,
    );
  }
}
