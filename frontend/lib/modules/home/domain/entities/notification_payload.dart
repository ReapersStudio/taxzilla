import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/services/domain/entities/process.dart';
import 'package:taxzilla_app/modules/services/domain/entities/recur_at.dart';

part 'notification_payload.g.dart';

@JsonSerializable()
class NotificationPayload {
  @JsonKey(name: '_id')
  String id;
  String? name;
  String? description;
  List<Process>? processes;
  RecurAt? recurAt;
  dynamic repeatType;
  String? vertical;
  String? createdBy;
  bool? isActive;
  bool? isApproved;
  List<dynamic>? fees;
  List<dynamic>? requiredDocuments;
  DateTime? createdAt;
  DateTime? updatedAt;

  NotificationPayload({
    required this.id,
    this.name,
    this.description,
    this.processes,
    this.recurAt,
    this.repeatType,
    this.vertical,
    this.createdBy,
    this.isActive,
    this.isApproved,
    this.fees,
    this.requiredDocuments,
    this.createdAt,
    this.updatedAt,
  });

  factory NotificationPayload.fromJson(Map<String, dynamic> json) =>
      _$NotificationPayloadFromJson(json);
}
