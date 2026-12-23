/*
 * Copyright (c) 2025.
 */
import 'package:taxzilla_app/modules/jobs/data/model/request/compliant_job/upsert_compliant_job_service_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/compliant_jobs_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class AddCompliantJobServiceUseCase {
  final CompliantJobsRepository _compliantJobsRepository;

  AddCompliantJobServiceUseCase(this._compliantJobsRepository);

  Future<DataResponse<CompliantJob>> call({
    required String jobId,
    required UpsertCompliantJobServiceRequest request,
  }) async {
    return await _compliantJobsRepository.addCompliantJobService(
      jobId,
      request: request,
    );
  }
}
