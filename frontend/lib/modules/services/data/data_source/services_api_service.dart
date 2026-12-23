import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/compliant_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/next_recurrence_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/reject_service_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/update_service_pricing_request.dart';
import 'package:taxzilla_app/modules/services/data/model/request/service/upsert_service_request.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recurrence_info.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'services_api_service.g.dart';

@RestApi()
abstract class ServicesApiService {
  factory ServicesApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _ServicesApiService;

  @GET(ApiRoutes.services)
  Future<HttpResponse<DataResponse<PaginatedResponse<Service>>>> getServices({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.isApproved) bool? isApproved,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.vertical) String? vertical,
    @Query(ApiArguments.name) String? name,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.servicesWithId)
  Future<HttpResponse<DataResponse<Service>>> getServiceById(@Path() String id);

  @DELETE(ApiRoutes.deactivateService)
  Future<HttpResponse<DataResponse<Service>>> deactivateService(
      @Path() String id);

  @PUT(ApiRoutes.activateService)
  Future<HttpResponse<DataResponse<Service>>> activateService(
      @Path() String id);

  @PUT(ApiRoutes.approveService)
  Future<HttpResponse<DataResponse<Service>>> approveService(@Path() String id);

  @PUT(ApiRoutes.rejectService)
  Future<HttpResponse<DataResponse<Service>>> rejectService(
    @Path() String id,
    @Body() RejectServiceRequest request,
  );

  @PUT(ApiRoutes.servicesWithId)
  Future<HttpResponse<DataResponse<Service>>> updateService(
    @Path() String id,
    @Body() UpsertServiceRequest updateServiceRequest,
  );

  @PUT(ApiRoutes.servicePricing)
  Future<HttpResponse<DataResponse<Service>>> updateServicePricing(
    @Path() String id,
    @Body() UpdateServicePricingRequest request,
  );

  @POST(ApiRoutes.services)
  Future<HttpResponse<DataResponse<Service>>> createService(
      @Body() UpsertServiceRequest createServiceRequest);

  @POST(ApiRoutes.compliantService)
  Future<HttpResponse<DataResponse<Service>>> addCompliantService(
    @Path() String id,
    @Body() CompliantServiceRequest request,
  );

  @DELETE(ApiRoutes.compliantService)
  Future<HttpResponse<DataResponse<Service>>> removeCompliantService(
    @Path() String id,
    @Body() CompliantServiceRequest request,
  );

  @POST(ApiRoutes.calculateRecurrence)
  Future<HttpResponse<DataResponse<RecurrenceInfo>>> calculateRecurrence(
    @Path() String id,
    @Body() NextRecurrenceRequest request,
  );
}
