import 'package:json_annotation/json_annotation.dart';
import 'package:taxzilla_app/modules/home/domain/entities/notification.dart';

part 'notifications_data.g.dart';

@JsonSerializable()
class NotificationsData {
  List<Notification>? items;
  int? total;
  int? page;
  int? limit;

  NotificationsData({this.items, this.total, this.page, this.limit});

  factory NotificationsData.fromJson(Map<String, dynamic> json) =>
      _$NotificationsDataFromJson(json);
}
