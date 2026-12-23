// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Notification _$NotificationFromJson(Map<String, dynamic> json) => Notification(
  id: json['_id'] as String,
  uid: json['uid'] as String?,
  title: json['title'] as String?,
  body: json['body'] as String?,
  module: json['module'] as String?,
  clickAction: json['clickAction'] as String?,
  data: json['data'],
  event: json['event'] as String?,
  messageIds: (json['messageIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  deliverAt: json['deliverAt'] == null
      ? null
      : DateTime.parse(json['deliverAt'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  read: json['read'] == null
      ? null
      : Read.fromJson(json['read'] as Map<String, dynamic>),
);
