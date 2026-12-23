import 'package:taxzilla_app/modules/jobs/domain/entities/task.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/job_status.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/resources/repeat_type.dart';
import 'package:taxzilla_app/shared/data/models/data_response.dart';
import 'package:taxzilla_app/shared/data/models/paginated_response.dart';

abstract class TasksUseCase {
  Future<DataResponse<PaginatedResponse<Task>>> getTasks({
    int? limit,
    int? page,
    bool? isActive,
    String? sortBy,
    String? sortOrder,
  });

  Future<DataResponse> getTaskById(String id);

  Future<DataResponse> activateTask(String id);

  Future<DataResponse> deactivateTask(String id);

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
  });

  Future<DataResponse> updateTask({
    required String jobId,
    required JobStatus jobStatus,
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
  });

  Future<DataResponse> addNote({
    required String jobId,
    required String note,
  });

  Future<DataResponse> updateTaskStatus({
    required String jobId,
    required JobStatus jobStatus,
    required String reason,
  });
}
