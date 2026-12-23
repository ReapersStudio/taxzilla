import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/cancel_job_info.dart';
import 'package:taxzilla_app/modules/services/domain/entities/process.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/note.dart';

part 'job.g.dart';

@JsonSerializable()
class Job {
  @JsonKey(name: '_id')
  String id;
  String? name;
  Account? account;
  BaseUser? agent;
  List<BaseUser>? assignedTo;
  String? branch;
  String? cancelledReason;
  CancelJobInfo? cancelInfo;
  bool? canRecur;
  BaseUser? createdBy;
  BaseUser? cro;
  String? docFolder;
  String? documentStatus;
  DateTime? dueAt;
  RecurAt? dueRecurrence;
  DateTime? endAt;
  bool? isRecurred;
  String? jobId;
  DateTime? nextOccurrence;
  DateTime? nextOccurrenceDueAt;
  List<Note>? notes;
  Job? parent;
  String? paymentStatus;
  String? priority;
  Process? process;
  RecurAt? recurrence;
  String? repeatType;
  Service? service;
  String? serviceFor;
  String? serviceRemark;
  String? periodRemark;
  DateTime? startAt;
  String? status;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;

  Job({
    required this.id,
    this.account,
    this.agent,
    this.assignedTo,
    this.branch,
    this.canRecur,
    this.cancelledReason,
    this.cancelInfo,
    this.createdAt,
    this.createdBy,
    this.cro,
    this.docFolder,
    this.documentStatus,
    this.dueAt,
    this.dueRecurrence,
    this.endAt,
    this.isActive,
    this.isRecurred,
    this.jobId,
    this.name,
    this.nextOccurrence,
    this.nextOccurrenceDueAt,
    this.notes,
    this.parent,
    this.paymentStatus,
    this.periodRemark,
    this.priority,
    this.process,
    this.recurrence,
    this.repeatType,
    this.service,
    this.serviceFor,
    this.serviceRemark,
    this.startAt,
    this.status,
    this.updatedAt,
  });

  factory Job.fromJson(Map<String, dynamic> json) => _$JobFromJson(json);
}
