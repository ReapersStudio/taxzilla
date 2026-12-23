/*
 * Copyright (c) 2025.
 */

import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/create_task_request.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/update_task_status_request.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

abstract class TasksRepository {
  Future<DataResponse<PaginatedResponse<Task>>> getTasks({
    int? limit,
    int? page,
    bool? isActive,
    String? sortBy,
    String? sortOrder,
  });

  Future<DataResponse<Task>> getTaskById(String id);

  Future<DataResponse> createTask({required CreateTaskRequest request});

  Future<DataResponse> updateTask(
      {required CreateTaskRequest request, required String jobId});

  Future<DataResponse> addNote(
      {required String id, required AddNoteRequest request});

  Future<DataResponse> activateTask(String id);

  Future<DataResponse> deactivateTask(String id);

  Future<DataResponse> updateTaskStatus(
      {required String id, required UpdateTaskStatusRequest request});
}
