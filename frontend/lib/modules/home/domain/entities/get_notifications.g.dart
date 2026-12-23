// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_notifications.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetNotifications _$GetNotificationsFromJson(Map<String, dynamic> json) =>
    GetNotifications(
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : NotificationsData.fromJson(json['data'] as Map<String, dynamic>),
    );
