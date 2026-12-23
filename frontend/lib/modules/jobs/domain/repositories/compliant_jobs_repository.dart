import 'package:taxzilla_app/modules/jobs/data/model/request/compliant_job/upsert_compliant_job_service_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

abstract class CompliantJobsRepository {
  Future<DataResponse<CompliantJob>> getCompliantJobs(String jobId);

  Future<DataResponse<CompliantJob>> createCompliantJob(String jobId);

  Future<DataResponse<CompliantJob>> addCompliantJobService(
    String jobId, {
    required UpsertCompliantJobServiceRequest request,
  });

  Future<DataResponse<CompliantJob>> updateCompliantJob(
    String jobId,
    String compliantJobId, {
    required UpsertCompliantJobServiceRequest request,
  });

  Future<DataResponse<CompliantJob>> removeCompliantJob(
    String jobId,
    String compliantJobId,
  );
}
