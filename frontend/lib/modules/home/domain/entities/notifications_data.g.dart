// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationsData _$NotificationsDataFromJson(Map<String, dynamic> json) =>
    NotificationsData(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => Notification.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toInt(),
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
    );
