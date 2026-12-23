import 'dart:async';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/task_status_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_prefixes_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_quote_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/request/update_roles_request.dart';
import 'package:taxzilla_app/modules/configs/data/models/response/configs_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'configs_api_service.g.dart';

@RestApi()
abstract class ConfigsApiService {
  factory ConfigsApiService(Dio dio,
      {String baseUrl, ParseErrorLogger? errorLogger}) = _ConfigsApiService;

  @GET(ApiRoutes.configs)
  Future<HttpResponse<ConfigsResponse>> getConfigs();

  @PUT(ApiRoutes.updateQuoteOfTheDay)
  Future<HttpResponse<ConfigsResponse>> updateQuoteOfTheDay(
    @Body() UpdateQuoteRequest quoteRequest,
  );

  @PUT(ApiRoutes.updatePrefixes)
  Future<HttpResponse<ConfigsResponse>> updatePrefixes(
    @Body() UpdatePrefixesRequest prefixesRequest,
  );

  @PUT(ApiRoutes.updateRoles)
  Future<HttpResponse<ConfigsResponse>> updateRoles(
    @Body() UpdateRolesRequest rolesRequest,
  );

  @POST(ApiRoutes.createTaskStatus)
  Future<HttpResponse<ConfigsResponse>> createTaskStatus(
    @Body() CreateTaskStatusRequest request,
  );

  @PATCH(ApiRoutes.taskStatusWithId)
  Future<HttpResponse<ConfigsResponse>> updateTaskStatus(
    @Path() String id,
    @Body() UpdateTaskStatusRequest request,
  );

  @DELETE(ApiRoutes.taskStatusWithId)
  Future<HttpResponse<ConfigsResponse>> deleteTaskStatus(
    @Path() String id,
  );

  @PATCH(ApiRoutes.activateTaskStatus)
  Future<HttpResponse<ConfigsResponse>> activateTaskStatus(
    @Path() String id,
  );
}
