import 'package:appflowy_popover/appflowy_popover.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/notification_controller.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/notification_card.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_colors.dart';

class NotificationButton extends GetView<NotificationController> {
  const NotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isInitializing.value
          ? const Center(child: CircularProgressIndicator())
          : Popover(
              controller: controller.notificationPopoverController,
              popupBuilder: (context) {
                return Padding(
                  padding: const EdgeInsets.all(8),
                  child: const NotificationCard().animate().slideY(
                        begin: -1,
                        end: 0,
                      ),
                );
              },
              maskDecoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
              ),
              child: IconButton(
                onPressed: controller.openNotifications,
                icon: Badge(
                  isLabelVisible: controller.unreadNotifications.value != 0,
                  backgroundColor: AppColors.errorColor,
                  label: Text(
                    controller.unreadNotifications.value.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  child: SvgPicture.asset(
                    colorFilter: ColorFilter.mode(
                        Get.theme.iconTheme.color!, BlendMode.srcIn),
                    AppAssets.notification,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
    );
  }
}
