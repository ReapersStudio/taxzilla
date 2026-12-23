import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/create_job_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/job/update_job_status_request.dart';
import 'package:taxzilla_app/modules/jobs/data/model/response/job/get_jobs_response.dart';
import 'package:taxzilla_app/modules/jobs/data/model/response/job/job_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'jobs_api_service.g.dart';

@RestApi()
abstract class JobsApiService {
  factory JobsApiService(Dio dio,
      {String? baseUrl, ParseErrorLogger? errorLogger}) = _JobsApiService;

  @GET(ApiRoutes.jobs)
  Future<HttpResponse<GetJobsResponse>> getJobs({
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
    @Query(ApiArguments.assignedTo) String? assignedTo,
  });

  @GET(ApiRoutes.jobsWithId)
  Future<HttpResponse<JobResponse>> getJobById(
    @Path() String id,
  );

  @POST(ApiRoutes.addJobNote)
  Future<HttpResponse<MessageResponse>> addNote(
    @Path() String id,
    @Body() AddNoteRequest request,
  );

  @POST(ApiRoutes.jobs)
  Future<HttpResponse<JobResponse>> createJob(
    @Body() CreateJobRequest request,
  );

  @DELETE(ApiRoutes.jobsWithId)
  Future<HttpResponse<JobResponse>> deactivateJob(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateJob)
  Future<HttpResponse<JobResponse>> activateJob(
    @Path() String id,
  );

  @PUT(ApiRoutes.jobStatus)
  Future<HttpResponse<JobResponse>> updateJobStatus(
    @Path() String id,
    @Body() UpdateJobStatusRequest request,
  );

  @PATCH(ApiRoutes.jobsWithId)
  Future<HttpResponse<JobResponse>> updateJob(
    @Path() String id,
    @Body() CreateJobRequest request,
  );
}
