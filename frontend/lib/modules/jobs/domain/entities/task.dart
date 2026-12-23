import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/note.dart';

part 'task.g.dart';

@JsonSerializable()
class Task {
  @JsonKey(name: '_id')
  String id;
  String? name;
  List<BaseUser>? assignedTo;
  String? branch;
  String? cancelledReason;
  BaseUser? createdBy;
  String? deactivateReason;
  String? docFolder;
  DateTime? dueAt;
  RecurAt? dueRecurrence;
  DateTime? endAt;
  bool? isRecurred;
  DateTime? nextOccurrence;
  List<Note>? notes;
  String? parent;
  String? priority;
  RecurAt? recurrence;
  String? repeatType;
  BaseUser? reportingTo;
  DateTime? startAt;
  String? status;
  String? taskId;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  Task({
    required this.id,
    this.assignedTo,
    this.branch,
    this.cancelledReason,
    this.createdAt,
    this.createdBy,
    this.deactivateReason,
    this.docFolder,
    this.dueAt,
    this.dueRecurrence,
    this.endAt,
    this.isActive,
    this.isRecurred,
    this.name,
    this.nextOccurrence,
    this.notes,
    this.parent,
    this.priority,
    this.recurrence,
    this.repeatType,
    this.reportingTo,
    this.startAt,
    this.status,
    this.taskId,
    this.updatedAt,
  });

  factory Task.fromJson(Map<String, dynamic> json) => _$TaskFromJson(json);
}
