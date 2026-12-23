import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/notification_controller.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/notification_tile.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/no_content_message.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:uicons/uicons.dart';

class NotificationLayout extends GetView<NotificationController> {
  final void Function()? onPressed;

  final bool notificationCard;

  const NotificationLayout({
    super.key,
    this.onPressed,
    this.notificationCard = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          notificationCard
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Padding(
                        padding: 16.horizontalPadding,
                        child: Text(
                          TrConstants.notifications.tr,
                          style: Get.theme.textTheme.bodyLarge,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                          iconSize: 12,
                          onPressed: controller.openNotificationPage,
                          icon: Icon(UIcons.regularRounded
                              .arrow_up_right_and_arrow_down_left_from_center),
                        ),
                        IconButton(
                          iconSize: 12,
                          onPressed: controller.closePopover,
                          icon: Icon(UIcons.regularRounded.x),
                        ),
                      ],
                    ),
                  ],
                )
              : DetailPageAppBar(
                  title: TrConstants.notifications.tr,
                ),
          Padding(
            padding: 16.horizontalPadding,
            child: Text(
              TrConstants.stayUpdated.tr,
              style: Get.theme.textTheme.bodySmall
                  ?.copyWith(color: Get.theme.hintColor),
            ),
          ),
          16.vspace,
          SizedBox(
            width: context.width,
            height: 48,
            child: ColoredBox(
              color: Get.theme.focusColor.withOpacity(0.1),
              child: Row(
                children: [
                  TextButton(
                    onPressed: controller.onTapAll,
                    child: Text(
                      TrConstants.all.tr,
                      style: Get.textTheme.bodyMedium?.copyWith(
                          color: controller.isUnread.value
                              ? Get.theme.hintColor
                              : Get.theme.colorScheme.primary),
                    ),
                  ),
                  TextButton(
                    onPressed: controller.onTapUnread,
                    child: Text(
                      '${TrConstants.unRead.tr} ${controller.getUnreadCount}',
                      style: Get.textTheme.bodyMedium?.copyWith(
                          color: controller.isUnread.value
                              ? Get.theme.colorScheme.primary
                              : Get.theme.hintColor),
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: controller.markAllRead,
                    child: Text(
                      TrConstants.markAllAsRead.tr,
                      style: TextStyle(color: Get.theme.hintColor),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Material(
              child: controller.isFetchingNotifications.value
                  ? const Center(child: NotificationListShimmer())
                  : SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          16.vspace,
                          controller.notifications.isEmpty
                              ? Center(
                                  child: NoContentMessage(
                                    title:
                                        TrConstants.notificationEmptyTitle.tr,
                                    message:
                                        TrConstants.notificationEmptyMessage.tr,
                                    image: AppAssets.openMail,
                                    showBackButton: false,
                                  ),
                                )
                              : ListView.separated(
                                  shrinkWrap: true,
                                  separatorBuilder: (context, index) =>
                                      const Divider(
                                    height: 1,
                                  ),
                                  itemCount: controller.notifications.length,
                                  itemBuilder: (context, index) {
                                    return NotificationTile(
                                        onTap: () => controller
                                            .onTapNotification(controller
                                                .notifications[index]),
                                        notification:
                                            controller.notifications[index]);
                                  },
                                ),
                          16.vspace,
                          if (controller.canGoToNextPage) ...[
                            Padding(
                              padding: 16.bottomPadding,
                              child: Center(
                                child: TextButton(
                                  onPressed: controller.paginate,
                                  child: controller.isPaginating.value
                                      ? const SizedBox(
                                          height: 16,
                                          width: 16,
                                          child: CircularProgressIndicator(),
                                        )
                                      : Text(TrConstants.loadMore.tr),
                                ),
                              ),
                            ),
                          ]
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
