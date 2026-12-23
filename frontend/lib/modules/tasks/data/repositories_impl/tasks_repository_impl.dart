/*
 * Copyright (c) 2025.
 */

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/modules/tasks/data/data_source/tasks_api_service.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/create_task_request.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/update_task_status_request.dart';
import 'package:taxzilla_app/modules/tasks/data/model/response/get_tasks_response.dart';
import 'package:taxzilla_app/modules/tasks/data/model/response/task_response.dart';
import 'package:taxzilla_app/modules/tasks/domain/repositories/tasks_repository.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksApiService _tasksApiService;

  TasksRepositoryImpl(this._tasksApiService);

  @override
  Future<DataResponse> createTask({required CreateTaskRequest request}) async {
    try {
      final response = await _tasksApiService.createJob(request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<Task>> getTaskById(String id) async {
    try {
      final HttpResponse<TaskResponse> response =
          await _tasksApiService.getJobById(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateTaskStatus(
      {required String id, required UpdateTaskStatusRequest request}) async {
    try {
      final response = await _tasksApiService.updateJobStatus(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> deactivateTask(String id) async {
    try {
      final response = await _tasksApiService.deactivateJob(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> activateTask(String id) async {
    try {
      final response = await _tasksApiService.activateJob(id);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse<PaginatedResponse<Task>>> getTasks({
    int? limit,
    int? page,
    bool? isActive,
    String? sortBy,
    String? sortOrder,
  }) async {
    try {
      final HttpResponse<GetTasksResponse> response =
          await _tasksApiService.getJobs(
        page: page,
        limit: limit,
        isActive: isActive,
        sortBy: sortBy,
        sortOrder: sortOrder,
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
      final response = await _tasksApiService.addNote(id, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }

  @override
  Future<DataResponse> updateTask(
      {required CreateTaskRequest request, required String jobId}) async {
    try {
      final response = await _tasksApiService.updateJob(jobId, request);

      return DataResponse.fromHttpResponse(response);
    } on DioException catch (e) {
      return DataResponse.fromDioException(e);
    }
  }
}
