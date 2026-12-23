import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';

part 'create_job_request.g.dart';

@JsonSerializable(
    explicitToJson: true, includeIfNull: false, createToJson: true)
class CreateJobRequest {
  String? jobStatus;
  String? jobId;
  String? agent;
  String? account;
  String? assignedTo;
  bool? canRecur;
  String? cro;
  String? vertical;
  String? service;
  String? name;
  DateTime? nextOccurrence;
  DateTime? nextOccurrenceDueAt;
  String? serviceFor;
  String? serviceRemark;
  String? periodRemark;
  DateTime? startAt;
  DateTime? dueAt;
  RecurAt? recurrence;
  String? branch;
  String? repeatType;
  String? documentStatus;
  String? paymentStatus;
  String? status;

  CreateJobRequest({
    this.jobStatus,
    this.jobId,
    this.account,
    this.agent,
    this.canRecur,
    this.cro,
    this.vertical,
    this.service,
    this.name,
    this.nextOccurrence,
    this.nextOccurrenceDueAt,
    this.serviceFor,
    this.serviceRemark,
    this.periodRemark,
    this.assignedTo,
    this.dueAt,
    this.startAt,
    this.recurrence,
    this.branch,
    this.repeatType,
    this.documentStatus,
    this.paymentStatus,
    this.status,
  });

  factory CreateJobRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateJobRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateJobRequestToJson(this);
}
