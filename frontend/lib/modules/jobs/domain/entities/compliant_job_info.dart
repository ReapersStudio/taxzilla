/*
 * Copyright (c) 2025.
 */

import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/modules/jobs/domain/entities/job.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';

part 'compliant_job_info.g.dart';

@JsonSerializable()
class CompliantJobInfo {
  @JsonKey(name: '_id')
  String id;
  Account? account;
  Service? service;
  String? serviceFor;
  String? serviceRemark;
  DateTime? startAt;
  DateTime? dueAt;
  bool? isCreated;
  String? error;
  Job? createdJob;

  CompliantJobInfo({
    required this.id,
    this.account,
    this.service,
    this.serviceFor,
    this.serviceRemark,
    this.startAt,
    this.dueAt,
    this.isCreated,
    this.error,
    this.createdJob,
  });

  factory CompliantJobInfo.fromJson(Map<String, dynamic> json) =>
      _$CompliantJobInfoFromJson(json);
}
