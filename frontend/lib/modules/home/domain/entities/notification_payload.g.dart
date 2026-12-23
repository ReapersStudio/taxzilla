// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationPayload _$NotificationPayloadFromJson(Map<String, dynamic> json) =>
    NotificationPayload(
      id: json['_id'] as String,
      name: json['name'] as String?,
      description: json['description'] as String?,
      processes: (json['processes'] as List<dynamic>?)
          ?.map((e) => Process.fromJson(e as Map<String, dynamic>))
          .toList(),
      recurAt: json['recurAt'] == null
          ? null
          : RecurAt.fromJson(json['recurAt'] as Map<String, dynamic>),
      repeatType: json['repeatType'],
      vertical: json['vertical'] as String?,
      createdBy: json['createdBy'] as String?,
      isActive: json['isActive'] as bool?,
      isApproved: json['isApproved'] as bool?,
      fees: json['fees'] as List<dynamic>?,
      requiredDocuments: json['requiredDocuments'] as List<dynamic>?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );
