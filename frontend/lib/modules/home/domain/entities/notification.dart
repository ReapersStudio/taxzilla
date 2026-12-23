import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/home/domain/entities/read.dart';

part 'notification.g.dart';

@JsonSerializable()
class Notification {
  @JsonKey(name: '_id')
  String id;
  dynamic data;
  String? uid;
  String? title;
  String? body;
  String? module;
  String? event;
  String? clickAction;
  List<String>? messageIds;
  DateTime? deliverAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  Read? read;

  Notification({
    required this.id,
    this.uid,
    this.title,
    this.body,
    this.module,
    this.clickAction,
    this.data,
    this.event,
    this.messageIds,
    this.deliverAt,
    this.createdAt,
    this.updatedAt,
    this.read,
  });

  factory Notification.fromJson(Map<String, dynamic> json) =>
      _$NotificationFromJson(json);
}
