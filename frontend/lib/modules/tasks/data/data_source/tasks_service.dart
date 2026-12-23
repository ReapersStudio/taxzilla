import 'dart:developer';

import 'package:extension_kit/extension_kit.dart';
import 'package:socket_io_client/socket_io_client.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/job_type.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class TasksService {
  late Socket socket;

  final String token;

  TasksService(this.token) {
    connect();
  }

  void connect() {
    socket = io(
        ApiRoutes.tasksSocket,
        OptionBuilder().setTransports([ApiArguments.websocket]).setQuery({
          'authorization': 'Bearer $token'
        }).setExtraHeaders({'authorization': 'Bearer $token'}).build());

    // Connect to the server
    socket.connect();

    // Listen for connection
    socket.onConnect((data) {
      log('Connected to WebSocket server $data');
    });

    socket.on('connection', (data) {
      log('Tag: on connect server $data');
    });

    // Listen for disconnection
    socket.onDisconnect((_) {
      log('Disconnected from WebSocket server');
    });

    // Listen for error events
    socket.onError((data) {
      log('Socket Error: $data');
    });
  }

  void sendMessage(String event, dynamic message) {
    socket.emit(event, message);
  }

  void getTasks({
    JobType? jobType,
    int page = 1,
    int limit = 10,
    String? jobId,
    String? parent,
    String? sortBy,
    String? sortOrder,
    DateTime? startBefore,
    DateTime? endBefore,
    DateTime? createdAtBefore,
    DateTime? createdAtAfter,
    DateTime? dueAtFrom,
    DateTime? dueAtTo,
    String? status,
    List<String>? cro,
    List<String>? account,
    List<String>? service,
    List<String>? vertical,
    List<String>? createdBy,
    List<String>? assignedTo,
    List<String>? reportTo,
    bool? isActive,
  }) {
    final request = {
      'page': page,
      'limit': limit,
      if (isActive != null) 'isActive': isActive,
      if (jobType != null) 'jobType': jobType.id,
      if (jobId != null) 'jobId': jobId,
      if (parent != null) 'parent': parent,
      if (sortBy != null) 'sortBy': sortBy,
      if (sortOrder != null) 'sortOrder': sortOrder,
      if (startBefore != null)
        'startBefore': startBefore.toLocal().toIso8601String(),
      if (endBefore != null) 'endBefore': endBefore.toLocal().toIso8601String(),
      if (createdAtBefore != null)
        'createdAtBefore': createdAtBefore.toLocal().toIso8601String(),
      if (createdAtAfter != null)
        'createdAtAfter': createdAtAfter.toLocal().toIso8601String(),
      if (dueAtFrom != null) 'dueAtFrom': dueAtFrom.toLocal().toIso8601String(),
      if (dueAtTo != null) 'dueAtTo': dueAtTo.toLocal().toIso8601String(),
      if (status != null) 'status': [status],
      if (cro.isNotNullOrEmpty()) 'cro': cro,
      if (account.isNotNullOrEmpty()) 'account': account,
      if (service.isNotNullOrEmpty()) 'service': service,
      if (vertical.isNotNullOrEmpty()) 'vertical': vertical,
      if (createdBy.isNotNullOrEmpty()) 'createdBy': createdBy,
      if (assignedTo.isNotNullOrEmpty()) 'assignedTo': assignedTo,
      if (reportTo.isNotNullOrEmpty()) 'reportTo': reportTo,
    };

    log('Tag: Request $request');

    socket.emit('findAllTasks', request);
  }

  void getSingleTask(String taskId) {
    final request = {'id': taskId};

    log('Tag: Request $request');

    socket.emit('findOneTask', request);
  }

  void updateTask(
    String id, {
    String? name,
    DateTime? startAt,
    DateTime? dueAt,
    String? status,
    String? reason,
    String? priority,
    List<String>? assignedTo,
    String? reportingTo,
  }) {
    final request = {
      'id': id,
      if (name != null) 'name': name,
      if (dueAt != null) 'dueAt': dueAt.toLocal().toIso8601String(),
      if (startAt != null) 'startAt': startAt.toLocal().toIso8601String(),
      if (status != null) 'status': status,
      if (reason != null) 'reason': reason,
      if (priority != null) 'priority': priority,
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (reportingTo != null) 'reportingTo': reportingTo,
    };

    log('Tag: Update Request $request');
    socket.emit('updateTask', request);
  }

  void updateTaskStatus(
    String id, {
    String? status,
  }) {
    final request = {
      'id': id,
      if (status != null) 'status': status,
    };

    log('Tag: Update Task Status Request $request');
    socket.emit('updateTaskStatus', request);
  }

  void createTask({
    required String name,
    required String job,
    List<String>? assignedTo,
    String? parent,
    String? reportTo,
    String? documentStatus,
    DateTime? dueAt,
    DateTime? startAt,
    String? status,
  }) {
    final request = {
      'job': job,
      'name': name,
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (reportTo != null) 'reportTo': reportTo,
      if (documentStatus != null) 'documentStatus': documentStatus,
      if (dueAt != null) 'dueAt': dueAt.toLocal().toIso8601String(),
      if (parent != null) 'parent': parent,
      if (startAt != null) 'startAt': startAt.toLocal().toIso8601String(),
      if (status != null) 'status': status,
    };

    socket.emit('createTask', request);
  }

  void listenToEvent(String event, Function(dynamic) callback) {
    socket.on(event, (data) {
      callback(data);
    });
  }

  void disconnect() {
    socket.disconnect();
  }

  void dispose() {
    socket.dispose();
  }
}
