/*
 * Copyright (c) 2025.
 */

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/create_task_request.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/update_task_status_request.dart';
import 'package:taxzilla_app/modules/tasks/data/model/response/get_tasks_response.dart';
import 'package:taxzilla_app/modules/tasks/data/model/response/task_response.dart';
import 'package:taxzilla_app/shared/data/models/response/message_response.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

part 'tasks_api_service.g.dart';

@RestApi()
abstract class TasksApiService {
  factory TasksApiService(Dio dio,
      {String? baseUrl, ParseErrorLogger? errorLogger}) = _TasksApiService;

  @GET(ApiRoutes.tasks)
  Future<HttpResponse<GetTasksResponse>> getJobs({
    @Query(ApiArguments.sortBy) String? sortBy,
    @Query(ApiArguments.sortOrder) String? sortOrder,
    @Query(ApiArguments.isActive) bool? isActive,
    @Query(ApiArguments.page) int? page,
    @Query(ApiArguments.limit) int? limit,
  });

  @GET(ApiRoutes.tasksWithId)
  Future<HttpResponse<TaskResponse>> getJobById(
    @Path() String id,
  );

  @POST(ApiRoutes.addTaskNote)
  Future<HttpResponse<MessageResponse>> addNote(
    @Path() String id,
    @Body() AddNoteRequest request,
  );

  @POST(ApiRoutes.tasks)
  Future<HttpResponse<MessageResponse>> createJob(
    @Body() CreateTaskRequest request,
  );

  @DELETE(ApiRoutes.tasksWithId)
  Future<HttpResponse<MessageResponse>> deactivateJob(
    @Path() String id,
  );

  @PUT(ApiRoutes.activateTask)
  Future<HttpResponse<MessageResponse>> activateJob(
    @Path() String id,
  );

  @PUT(ApiRoutes.taskStatus)
  Future<HttpResponse<MessageResponse>> updateJobStatus(
    @Path() String id,
    @Body() UpdateTaskStatusRequest request,
  );

  @PATCH(ApiRoutes.tasksWithId)
  Future<HttpResponse<MessageResponse>> updateJob(
    @Path() String id,
    @Body() CreateTaskRequest request,
  );
}
