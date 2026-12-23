import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/jobs/data/model/request/compliant_job/upsert_compliant_job_service_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/compliant_job.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'compliant_jobs_api_service.g.dart';

@RestApi()
abstract class CompliantJobsApiService {
  factory CompliantJobsApiService(
    Dio dio, {
    String? baseUrl,
    ParseErrorLogger? errorLogger,
  }) = _CompliantJobsApiService;

  @GET(ApiRoutes.compliantJobs)
  Future<HttpResponse<DataResponse<CompliantJob>>> getCompliantJobs(
      @Path() String jobId);

  @POST(ApiRoutes.compliantJobs)
  Future<HttpResponse<DataResponse<CompliantJob>>> createCompliantJob(
      @Path() String jobId);

  @POST(ApiRoutes.addCompliantJob)
  Future<HttpResponse<DataResponse<CompliantJob>>> addCompliantJobService(
    @Path() String jobId,
    @Body() UpsertCompliantJobServiceRequest request,
  );

  @PUT(ApiRoutes.compliantJobsWithId)
  Future<HttpResponse<DataResponse<CompliantJob>>> updateCompliantJob(
    @Path() String jobId,
    @Path() String compliantJobId,
    @Body() UpsertCompliantJobServiceRequest request,
  );

  @DELETE(ApiRoutes.compliantJobsWithId)
  Future<HttpResponse<DataResponse<CompliantJob>>> removeCompliantJob(
    @Path() String jobId,
    @Path() String compliantJobId,
  );
}
