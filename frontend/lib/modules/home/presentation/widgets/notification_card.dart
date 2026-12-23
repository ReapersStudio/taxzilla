import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/home/presentation/controller/notification_controller.dart';
import 'package:taxzilla_app/modules/home/presentation/widgets/notification_layout.dart';

class NotificationCard extends GetView<NotificationController> {
  const NotificationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Get.theme.cardColor,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.3),
              spreadRadius: 0.3,
              blurRadius: 8.0),
        ],
      ),
      constraints: BoxConstraints(
        maxHeight: double.infinity,
        maxWidth: min(context.width, 500),
      ),
      child: const NotificationLayout(
        notificationCard: true,
      ),
    )
        .animate()
        .scale(
            begin: const Offset(0.0, 0.5),
            end: const Offset(1, 1),
            curve: Curves.easeOut)
        .slideY(begin: -0.7, end: 0, curve: Curves.easeOut)
        .slideX(begin: 0.3, end: 0, curve: Curves.easeOut)
        .fade(curve: Curves.easeOut);
  }
}
