/*
 * Copyright (c) 2025.
 */
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/compliant_jobs_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class GetCompliantJobsUseCase {
  final CompliantJobsRepository _compliantJobsRepository;

  GetCompliantJobsUseCase(this._compliantJobsRepository);

  Future<DataResponse<CompliantJob>> call({
    required String jobId,
  }) async {
    return await _compliantJobsRepository.getCompliantJobs(jobId);
  }
}
