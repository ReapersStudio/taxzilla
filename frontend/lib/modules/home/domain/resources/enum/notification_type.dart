import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_routes.dart';
import 'package:uicons/uicons.dart';

enum NotificationType {
  enquiry(id: 'enquiry.created', location: AppRoutes.enquiries),
  serviceCreated(id: 'service.created', location: AppRoutes.services),
  serviceApproved(id: 'service.approved', location: AppRoutes.services),
  serviceRejected(id: 'service.rejected', location: AppRoutes.services),
  job(id: 'job.created', location: AppRoutes.onGoingJobs),
  task(id: 'task.created', location: AppRoutes.tasks);

  const NotificationType({
    required this.id,
    required this.location,
  });

  final String id;
  final String location;
}

extension NotificationTypeConvertor on String? {
  NotificationType? get toNotificationType =>
      NotificationType.values.firstWhereOrNull((e) => e.id == this);

  String? getNotificationRoute({String? id}) => id != null
      ? '${toNotificationType?.location}/$id'
      : toNotificationType?.location;

  IconData get icon {
    NotificationType? type = toNotificationType;

    switch (type) {
      case NotificationType.enquiry:
        return UIcons.regularRounded.ticket;
      case NotificationType.serviceCreated:
        return UIcons.regularRounded.mailbox;
      case NotificationType.serviceApproved:
        return UIcons.regularRounded.mailbox;
      case NotificationType.serviceRejected:
        return UIcons.regularRounded.mailbox;
      case NotificationType.job:
        return UIcons.regularRounded.business_time;
      case NotificationType.task:
        return UIcons.regularRounded.list_check;
      default:
        return UIcons.regularRounded.bell;
    }
  }
}
