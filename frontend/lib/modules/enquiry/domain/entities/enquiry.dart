import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/client/domain/entities/account.dart';
import 'package:taxzilla_app/shared/domain/entities/base_user.dart';
import 'package:taxzilla_app/shared/domain/entities/note.dart';
import 'package:taxzilla_app/modules/enquiry/domain/entities/work_period.dart';
import 'package:taxzilla_app/modules/services/domain/entities/service.dart';

part 'enquiry.g.dart';

@JsonSerializable()
class Enquiry {
  @JsonKey(name: '_id')
  String id;
  Account? account;
  BaseUser? agent;
  Service? service;
  BaseUser? createdBy;
  bool? isActive;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? cancelReason;
  String? status;
  String? serviceFor;
  String? serviceRemark;
  BaseUser? assignedTo;
  List<Note>? notes;
  DateTime? followup;
  DateTime? enquiredOn;
  String? enquiryId;
  WorkPeriod? workPeriod;

  Enquiry({
    required this.id,
    this.account,
    this.agent,
    this.service,
    this.createdBy,
    this.isActive,
    this.createdAt,
    this.updatedAt,
    this.status,
    this.cancelReason,
    this.serviceFor,
    this.serviceRemark,
    this.assignedTo,
    this.notes,
    this.followup,
    this.enquiredOn,
    this.enquiryId,
    this.workPeriod,
  });

  factory Enquiry.fromJson(Map<String, dynamic> json) =>
      _$EnquiryFromJson(json);
}
