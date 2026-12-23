import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/jobs/data/data_sources/jobs_api_service.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/create_job_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/update_job_status_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/response/job/get_jobs_response.dart';
import 'package:taxzilla_app/modules/jobs/data/model/response/job/job_response.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/jobs/domain/repositories/jobs_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

class JobsRepositoryImpl implements JobsRepository {
  final JobsApiService _jobsApiService;

  JobsRepositoryImpl(this._jobsApiService);

  @override
  Future<DataResponse<Job>> createJob(
      {required CreateJobRequest request}) async {
    try {
      final response = await _jobsApiService.createJob(request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Job>> getJobById(String id) async {
    try {
      final HttpResponse<JobResponse> response =
          await _jobsApiService.getJobById(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Job>> updateJobStatus(
      {required String id, required UpdateJobStatusRequest request}) async {
    try {
      final HttpResponse<JobResponse> response =
          await _jobsApiService.updateJobStatus(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Job>> deactivateJob(String id) async {
    try {
      final HttpResponse<JobResponse> response =
          await _jobsApiService.deactivateJob(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Job>> activateJob(String id) async {
    try {
      final HttpResponse<JobResponse> response =
          await _jobsApiService.activateJob(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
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
    try {
      final HttpResponse<GetJobsResponse> response =
          await _jobsApiService.getJobs(
        page: page,
        limit: limit,
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
        assignedTo: assignedTo,
      );

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> addNote(
      {required String id, required AddNoteRequest request}) async {
    try {
      final response = await _jobsApiService.addNote(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Job>> updateJob(
      {required CreateJobRequest request, required String jobId}) async {
    try {
      final response = await _jobsApiService.updateJob(jobId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
