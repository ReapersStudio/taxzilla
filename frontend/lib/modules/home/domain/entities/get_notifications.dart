import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/home/domain/entities/notifications_data.dart';

part 'get_notifications.g.dart';

@JsonSerializable()
class GetNotifications {
  String? message;
  NotificationsData? data;

  GetNotifications({this.message, this.data});

  factory GetNotifications.fromJson(Map<String, dynamic> json) =>
      _$GetNotificationsFromJson(json);
}
