/*
 * Copyright (c) 2025.
 */

import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';

part 'create_task_request.g.dart';

@JsonSerializable(
    explicitToJson: true, includeIfNull: false, createToJson: true)
class CreateTaskRequest {
  List<String>? assignedTo;
  String? branch;
  DateTime? dueAt;
  RecurAt? dueRecurrence;
  DateTime? endAt;
  String name;
  String? parent;
  RecurAt? recurrence;
  String repeatType;
  String? reportingTo;
  DateTime? startAt;
  String? status;

  CreateTaskRequest({
    required this.name,
    required this.repeatType,
    this.assignedTo,
    this.endAt,
    this.startAt,
    this.recurrence,
    this.branch,
    this.dueAt,
    this.dueRecurrence,
    this.parent,
    this.reportingTo,
    this.status,
  });

  factory CreateTaskRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateTaskRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateTaskRequestToJson(this);
}
