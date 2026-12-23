import 'package:taxzilla_app/modules/home/domain/entities/unread_data.dart';

class NotificationConnection {
  String? message;
  UnReadData? data;

  NotificationConnection({this.message, this.data});

  factory NotificationConnection.fromJson(Map<String, dynamic> json) {
    return NotificationConnection(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UnReadData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'data': data?.toJson(),
      };
}
