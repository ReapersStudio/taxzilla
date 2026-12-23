import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/jobs_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class GetJobDetailsUseCase {
  final JobsRepository _jobsRepository;

  GetJobDetailsUseCase(this._jobsRepository);

  Future<DataResponse<Job>> call(
    String jobId,
  ) async {
    return await _jobsRepository.getJobById(jobId);
  }
}
