import 'package:flutter/material.dart' hide Notification;
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/domain/entities/notification.dart';
import 'package:taxzilla_app/modules/home/domain/resources/enum/notification_type.dart';

class NotificationTile extends StatelessWidget {
  /// Notification Data to be diaplayed.
  final Notification notification;

  /// A callback that is trigged when the title is tapped.
  final void Function() onTap;

  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: notification.read?.isRead == true
              ? null
              : Get.theme.colorScheme.primaryContainer.withOpacity(0.5),
        ),
        child: ListTile(
          leading: Padding(
            padding: 8.rightPadding,
            child: Icon(
              notification.module.icon,
              size: 36,
              color: Get.theme.colorScheme.primary,
            ),
          ),
          title: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  notification.title ?? '',
                  style: Get.theme.textTheme.bodyMedium,
                ),
              ),
              4.hspace,
              Text(
                notification.deliverAt?.toDDMMMYYYYWithSpace ?? '--',
                style: Get.theme.textTheme.labelSmall
                    ?.copyWith(color: Get.theme.hintColor),
              ),
            ],
          ),
          subtitle: Padding(
            padding: 4.verticalPadding,
            child: Text(
              notification.body ?? '',
              style: Get.theme.textTheme.bodySmall
                  ?.copyWith(color: Get.theme.hintColor),
            ),
          ),
        ),
      ),
    );
  }
}
