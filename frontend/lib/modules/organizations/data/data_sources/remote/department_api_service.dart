import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/organizations/data/model/request/upsert_department_request.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/departments/department_response.dart';
import 'package:taxzilla_app/modules/organizations/data/model/response/departments/get_departments_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'department_api_service.g.dart';

@RestApi()
abstract class DepartmentApiService {
  factory DepartmentApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _DepartmentApiService;

  @GET(ApiRoutes.departments)
  Future<HttpResponse<GetDepartmentsResponse>> getDepartments({
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
  });

  @GET(ApiRoutes.departmentWithId)
  Future<HttpResponse<DepartmentResponse>> getDepartmentById(
    @Path() String id,
  );

  @DELETE(ApiRoutes.deactivateDepartment)
  Future<HttpResponse<DepartmentResponse>> deactivateDepartment(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateDepartment)
  Future<HttpResponse<DepartmentResponse>> activateDepartment(
    @Path() String id,
  );

  @PUT(ApiRoutes.departmentWithId)
  Future<HttpResponse<DepartmentResponse>> updateDepartment(
    @Path() String id,
    @Body() UpsertDepartmentRequest departmentUpdateDetails,
  );

  @POST(ApiRoutes.departments)
  Future<HttpResponse<DepartmentResponse>> createDepartment(
    @Body() UpsertDepartmentRequest departmentDetails,
  );
}
