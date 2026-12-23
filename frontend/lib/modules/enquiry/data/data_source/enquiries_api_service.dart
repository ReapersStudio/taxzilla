import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/assign_employee_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/change_status_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/create_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_follow_up_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/update_enquiry_request.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/response/enquiry_response.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/response/get_enquiries_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'enquiries_api_service.g.dart';

@RestApi()
abstract class EnquiriesApiService {
  factory EnquiriesApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _EnquiriesApiService;

  @GET(ApiRoutes.enquiries)
  Future<HttpResponse<GetEnquiriesResponse>> getEnquiries({
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.account) String? account,
    @Query(ApiArguments.agent) String? agent,
    @Query(ApiArguments.assignedTo) String? assignedTo,
    @Query(ApiArguments.createdBy) String? createdBy,
    @Query(ApiArguments.enquiryId) String? enquiryId,
    @Query(ApiArguments.enquiredOnStartDate) String? enquiredOnStartDate,
    @Query(ApiArguments.enquiredOnEndDate) String? enquiredOnEndDate,
    @Query(ApiArguments.followupStartDate) String? followupStartDate,
    @Query(ApiArguments.followupEndDate) String? followupEndDate,
    @Query(ApiArguments.managedBy) String? managedBy,
    @Query(ApiArguments.service) String? service,
    @Query(ApiArguments.status) String? status,
    @Query(ApiArguments.vertical) String? vertical,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.enquiriesWithId)
  Future<HttpResponse<EnquiryResponse>> getEnquiryById(@Path() String id);

  @DELETE(ApiRoutes.deactivateEnquiry)
  Future<HttpResponse<MessageResponse>> deactivateEnquiry(@Path() String id);

  @PUT(ApiRoutes.activateEnquiry)
  Future<HttpResponse<MessageResponse>> activateEnquiry(@Path() String id);

  @PUT(ApiRoutes.assignEmployee)
  Future<HttpResponse<MessageResponse>> assignEmployee(
    @Path() String id,
    @Body() AssignEmployeeRequest request,
  );

  @PUT(ApiRoutes.changeStatus)
  Future<HttpResponse<MessageResponse>> changeStatus(
    @Path() String id,
    @Body() ChangeStatusRequest request,
  );

  @PUT(ApiRoutes.updateFollowUpDate)
  Future<HttpResponse<MessageResponse>> updateFollowUpDate(
    @Path() String id,
    @Body() UpdateFollowUpRequest request,
  );

  @POST(ApiRoutes.addNote)
  Future<HttpResponse<MessageResponse>> addNote(
    @Path() String id,
    @Body() AddNoteRequest request,
  );

  @PUT(ApiRoutes.enquiriesWithId)
  Future<HttpResponse<MessageResponse>> updateEnquiry(
    @Path() String id,
    @Body() UpdateEnquiryRequest enquiryDetails,
  );

  @POST(ApiRoutes.enquiries)
  Future<HttpResponse<MessageResponse>> createEnquiry(
      @Body() CreateEnquiryRequest enquiryDetails);
}
