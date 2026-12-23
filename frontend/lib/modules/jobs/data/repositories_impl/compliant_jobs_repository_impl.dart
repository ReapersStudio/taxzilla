import 'package:dio/dio.dart';
import 'package:taxzilla_app/modules/jobs/data/data_sources/compliant_jobs_api_service.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/compliant_job/upsert_compliant_job_service_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/compliant_jobs_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';

class CompliantJobsRepositoryImpl implements CompliantJobsRepository {
  final CompliantJobsApiService _compliantJobsApiService;

  CompliantJobsRepositoryImpl(this._compliantJobsApiService);

  @override
  Future<DataResponse<CompliantJob>> addCompliantJobService(String jobId,
      {required UpsertCompliantJobServiceRequest request}) async {
    try {
      final response =
          await _compliantJobsApiService.addCompliantJobService(jobId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<CompliantJob>> createCompliantJob(String jobId) async {
    try {
      final response = await _compliantJobsApiService.createCompliantJob(jobId);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<CompliantJob>> getCompliantJobs(String jobId) async {
    try {
      final response = await _compliantJobsApiService.getCompliantJobs(jobId);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<CompliantJob>> removeCompliantJob(
      String jobId, String compliantJobId) async {
    try {
      final response = await _compliantJobsApiService.removeCompliantJob(
          jobId, compliantJobId);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<CompliantJob>> updateCompliantJob(
      String jobId, String compliantJobId,
      {required UpsertCompliantJobServiceRequest request}) async {
    try {
      final response = await _compliantJobsApiService.updateCompliantJob(
          jobId, compliantJobId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
