import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_permission_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/designations/designation_response.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/designations/get_designations_response.dart';
import 'package:taxzilla_app/modules/permission/data/model/request/update_permission_request.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'designation_api_service.g.dart';

@RestApi()
abstract class DesignationApiService {
  factory DesignationApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _DesignationApiService;

  @GET(ApiRoutes.designations)
  Future<HttpResponse<GetDesignationsResponse>> getDesignations({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.designationWithId)
  Future<HttpResponse<DesignationResponse>> getDesignationById(
    @Path() String id,
  );

  @PUT(ApiRoutes.applyDesignationPermissions)
  Future<HttpResponse<MessageResponse>> applyDesignationPermissions(
    @Body() ApplyDesignationPermissionRequest request,
  );

  @DELETE(ApiRoutes.deactivateDesignation)
  Future<HttpResponse<DesignationResponse>> deactivateDesignation(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateDesignation)
  Future<HttpResponse<DesignationResponse>> activateDesignation(
    @Path() String id,
  );

  @PUT(ApiRoutes.designationWithId)
  Future<HttpResponse<DesignationResponse>> updateDesignation(
    @Path() String id,
    @Body() UpsertDesignationRequest designationUpdateDetails,
  );

  @PUT(ApiRoutes.designationPermission)
  Future<HttpResponse<DesignationResponse>> updateDesignationPermission(
    @Path() String id,
    @Body() UpdatePermissionRequest designationUpdateDetails,
  );

  @POST(ApiRoutes.designations)
  Future<HttpResponse<DesignationResponse>> createDesignation(
    @Body() UpsertDesignationRequest designationUpdateDetails,
  );
}
