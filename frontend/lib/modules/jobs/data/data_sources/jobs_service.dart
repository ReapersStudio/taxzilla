/*
 * Copyright (c) 2025.
 */

import 'dart:developer';

import 'package:extension_kit/extension_kit.dart';
import 'package:socket_io_client/socket_io_client.dart';
import 'package:taxzilla_app/modules/jobs/domain/resources/enum/job_type.dart';
import 'package:taxzilla_app/shared/data/resources/api_arguments.dart';
import 'package:taxzilla_app/shared/data/resources/api_routes.dart';

class JobsService {
  late Socket socket;

  final String token;

  JobsService(this.token) {
    connect();
  }

  void connect() {
    socket = io(
        ApiRoutes.jobsSocket,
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

  void getJobs({
    JobType? jobType,
    int page = 1,
    int limit = 10,
    String? jobId,
    String? parent,
    String? sortBy,
    String? sortOrder,
    String? managedBy,
    DateTime? startBefore,
    DateTime? endBefore,
    DateTime? createdAtBefore,
    DateTime? createdAtAfter,
    DateTime? dueAtBefore,
    DateTime? dueAtAfter,
    List<String>? status,
    List<String>? documentStatus,
    List<String>? paymentStatus,
    List<String>? agent,
    List<String>? cro,
    List<String>? account,
    List<String>? service,
    List<String>? vertical,
    List<String>? createdBy,
    List<String>? assignedTo,
    List<String>? reportTo,
    bool? isActive,
    bool? isCancelled,
    bool? canRecur,
    bool? haveFollowUp,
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
      if (dueAtBefore != null)
        'dueAtBefore': dueAtBefore.toLocal().toIso8601String(),
      if (dueAtAfter != null)
        'dueAtAfter': dueAtAfter.toLocal().toIso8601String(),
      if (createdAtBefore != null)
        'createdAtBefore': createdAtBefore.toLocal().toIso8601String(),
      if (createdAtAfter != null)
        'createdAtAfter': createdAtAfter.toLocal().toIso8601String(),
      if (status.isNotNullOrEmpty()) 'status': status,
      if (documentStatus.isNotNullOrEmpty()) 'documentStatus': documentStatus,
      if (paymentStatus.isNotNullOrEmpty()) 'paymentStatus': paymentStatus,
      if (agent.isNotNullOrEmpty()) 'agent': agent,
      if (cro.isNotNullOrEmpty()) 'cro': cro,
      if (account.isNotNullOrEmpty()) 'account': account,
      if (service.isNotNullOrEmpty()) 'service': service,
      if (vertical.isNotNullOrEmpty()) 'vertical': vertical,
      if (createdBy.isNotNullOrEmpty()) 'createdBy': createdBy,
      if (assignedTo.isNotNullOrEmpty()) 'assignedTo': assignedTo,
      if (reportTo.isNotNullOrEmpty()) 'reportTo': reportTo,
      if (isCancelled != null) 'isCancelled': isCancelled,
      if (canRecur != null) 'canRecur': canRecur,
      if (haveFollowUp != null) 'haveFollowUp': haveFollowUp,
    };

    log('Tag: Request $request');

    socket.emit('findAllJobs', request);
  }

  void getSingleJob(String taskId) {
    final request = {'id': taskId};

    log('Tag: Request $request');

    socket.emit('findOneJob', request);
  }

  Future<void> updateJob(
    String id, {
    bool? canRecur,
    String? name,
    DateTime? startAt,
    DateTime? dueAt,
    DateTime? nextOccurrence,
    DateTime? nextOccurrenceDueAt,
    String? status,
    String? reason,
    String? priority,
    String? paymentStatus,
    String? documentStatus,
    String? assignedTo,
    String? cro,
    String? serviceFor,
    String? serviceRemark,
    String? periodRemark,
  }) async {
    final request = {
      'id': id,
      if (name != null) 'name': name,
      if (canRecur != null) 'canRecur': canRecur,
      if (serviceRemark != null) 'serviceRemark': serviceRemark,
      if (periodRemark != null) 'periodRemark': periodRemark,
      if (serviceFor != null) 'serviceFor': serviceFor,
      if (dueAt != null) 'dueAt': dueAt.toLocal().toIso8601String(),
      if (startAt != null) 'startAt': startAt.toLocal().toIso8601String(),
      if (nextOccurrence != null)
        'nextOccurrence': nextOccurrence.toLocal().toIso8601String(),
      if (nextOccurrenceDueAt != null)
        'nextOccurrenceDueAt': nextOccurrenceDueAt.toLocal().toIso8601String(),
      if (status != null) 'status': status,
      if (reason != null) 'reason': reason,
      if (priority != null) 'priority': priority,
      if (paymentStatus != null) 'paymentStatus': paymentStatus,
      if (documentStatus != null) 'documentStatus': documentStatus,
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (cro != null) 'cro': cro,
    };

    log('Tag: Update Request $request');
    socket.emit('updateJob', request);
  }

  Future<void> updateJobStatus(
    String id, {
    String? status,
    String? reason,
  }) async {
    final request = {
      'id': id,
      if (status != null) 'status': status,
      if (reason != null) 'reason': reason,
    };

    log('Tag: Update Job Status Request $request');
    socket.emit('updateJobStatus', request);
  }

  Future<void> cancelJob(
    String jobId, {
    required String reason,
  }) async {
    final request = {
      'jobId': jobId,
      'reason': reason,
    };

    log('Tag: Cancel Job Request $request');
    socket.emit('cancelJob', request);
  }

  void createJob({
    required String name,
    required String job,
    String? assignedTo,
    String? cro,
    String? documentStatus,
    DateTime? dueAt,
    String? parent,
    String? paymentStatus,
    String? service,
    String? serviceFor,
    String? serviceRemark,
    DateTime? startAt,
    String? status,
  }) {
    final request = {
      'job': job,
      'name': name,
      if (assignedTo != null) 'assignedTo': assignedTo,
      if (cro != null) 'cro': cro,
      if (documentStatus != null) 'documentStatus': documentStatus,
      if (dueAt != null) 'dueAt': dueAt.toLocal().toIso8601String(),
      if (parent != null) 'parent': parent,
      if (paymentStatus != null) 'paymentStatus': paymentStatus,
      if (service != null) 'service': service,
      if (serviceFor != null) 'serviceFor': serviceFor,
      if (serviceRemark != null) 'serviceRemark': serviceRemark,
      if (startAt != null) 'startAt': startAt.toLocal().toIso8601String(),
      if (status != null) 'status': status,
    };

    socket.emit('createJob', request);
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
