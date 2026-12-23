import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/apply_designation_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/employee/deactivate_employee_request.dart';
import 'package:taxzilla_app/modules/permission/data/model/response/get_permissions_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_employee_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/employees/employee_response.dart';
import 'package:taxzilla_app/shared/data/models/response/get_user_data_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'employee_api_service.g.dart';

@RestApi()
abstract class EmployeeApiService {
  factory EmployeeApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _EmployeeApiService;

  @GET(ApiRoutes.employees)
  Future<HttpResponse<GetUserDataResponse>> getEmployees({
    @Query(ApiArguments.branch) String? branch,
    @Query(ApiArguments.department) String? department,
    @Query(ApiArguments.designation) String? designation,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.country) String? countries,
    @Query(ApiArguments.state) String? states,
    @Query(ApiArguments.district) String? districts,
    @Query(ApiArguments.roles) String? roles,
    @Query(ApiArguments.name) String? name,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.employeeWithId)
  Future<HttpResponse<EmployeeResponse>> getEmployeeById(
    @Path() String id,
  );

  @DELETE(ApiRoutes.deactivateEmployee)
  Future<HttpResponse<MessageResponse>> deactivateEmployee(
    @Path() String id,
    @Body() DeactivateEmployeeRequest request,
  );

  @PUT(ApiRoutes.employeeWithId)
  Future<HttpResponse<MessageResponse>> updateEmployee(
    @Path() String id,
    @Body() UpsertEmployeeRequest employeeUpdateDetails,
  );

  @PUT(ApiRoutes.activateEmployee)
  Future<HttpResponse<MessageResponse>> activateEmployee(
    @Path() String id,
  );

  @POST(ApiRoutes.applyDesignation)
  Future<HttpResponse<GetPermissionsResponse>> applyDesignation(
    @Path() String id,
    @Body() ApplyDesignationRequest request,
  );

  @POST(ApiRoutes.employees)
  Future<HttpResponse<MessageResponse>> createEmployee(
    @Body() UpsertEmployeeRequest employeeCreateDetails,
  );
}
