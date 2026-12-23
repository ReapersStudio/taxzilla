/*
 * Copyright (c) 2025.
 */

import 'package:taxzilla_app/modules/enquiry/data/model/request/add_note_request.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/job_status.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/create_task_request.dart';
import 'package:taxzilla_app/modules/tasks/data/model/request/update_task_status_request.dart';
import 'package:taxzilla_app/modules/tasks/domain/repositories/tasks_repository.dart';
import 'package:taxzilla_app/modules/tasks/domain/use_cases/tasks_use_case.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

class TasksUseCaseImpl implements TasksUseCase {
  final TasksRepository _tasksRepository;

  TasksUseCaseImpl(this._tasksRepository);

  @override
  Future<DataResponse> createTask({
    required String name,
    required RepeatType repeatType,
    List<String>? assignedTo,
    String? branch,
    DateTime? dueAt,
    RecurAt? dueRecurrence,
    DateTime? endAt,
    String? parent,
    RecurAt? recurrence,
    String? reportingTo,
    DateTime? startAt,
  }) async {
    CreateTaskRequest request = CreateTaskRequest(
      name: name,
      endAt: endAt,
      startAt: startAt,
      assignedTo: assignedTo,
      recurrence: recurrence,
      branch: branch,
      repeatType: repeatType.id,
      dueAt: dueAt,
      dueRecurrence: dueRecurrence,
      parent: parent,
      reportingTo: reportingTo,
    );

    return await _tasksRepository.createTask(request: request);
  }

  @override
  Future<DataResponse<Task>> getTaskById(String id) async {
    return await _tasksRepository.getTaskById(id);
  }

  @override
  Future<DataResponse> activateTask(String id) async {
    return await _tasksRepository.activateTask(id);
  }

  @override
  Future<DataResponse> deactivateTask(String id) async {
    return await _tasksRepository.deactivateTask(id);
  }

  @override
  Future<DataResponse<PaginatedResponse<Task>>> getTasks({
    int? limit,
    int? page,
    bool? isActive,
    String? sortBy,
    String? sortOrder,
  }) async {
    return await _tasksRepository.getTasks(
      limit: limit,
      page: page,
      isActive: isActive,
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  @override
  Future<DataResponse> addNote(
      {required String jobId, required String note}) async {
    AddNoteRequest request = AddNoteRequest(note: note);

    return await _tasksRepository.addNote(id: jobId, request: request);
  }

  @override
  Future<DataResponse> updateTaskStatus(
      {required String jobId,
      String? reason,
      required JobStatus jobStatus}) async {
    UpdateTaskStatusRequest request =
        UpdateTaskStatusRequest(jobStatus: jobStatus.id, reason: reason);

    return await _tasksRepository.updateTaskStatus(id: jobId, request: request);
  }

  @override
  Future<DataResponse> updateTask({
    required String jobId,
    required String name,
    required JobStatus jobStatus,
    required RepeatType repeatType,
    List<String>? assignedTo,
    String? branch,
    DateTime? dueAt,
    RecurAt? dueRecurrence,
    DateTime? endAt,
    String? parent,
    RecurAt? recurrence,
    String? reportingTo,
    DateTime? startAt,
  }) async {
    CreateTaskRequest request = CreateTaskRequest(
      name: name,
      status: jobStatus.id,
      assignedTo: assignedTo,
      repeatType: repeatType.id,
      branch: branch,
      dueAt: dueAt,
      dueRecurrence: dueRecurrence,
      endAt: endAt,
      parent: parent,
      recurrence: recurrence,
      reportingTo: reportingTo,
      startAt: startAt,
    );

    return await _tasksRepository.updateTask(request: request, jobId: jobId);
  }
}
