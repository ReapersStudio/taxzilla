import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/domain/entities/connectivity_status.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_assets.dart';
import 'package:taxzilla_app/shared/presentation/controller/internet_connectivity_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';

class ConnectivityWrapper extends GetView<InternetConnectivityController> {
  final Widget child;

  const ConnectivityWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.status.value == ConnectivityStatus.checking) {
        return const Scaffold(
          body: Center(child: CircularProgressIndicator.adaptive()),
        );
      }
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(child: child),
              if (controller.status.value == ConnectivityStatus.offline) ...[
                Container(
                  width: Get.width,
                  padding: 8.allPadding,
                  decoration: BoxDecoration(
                    color: Get.theme.colorScheme.surface,
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.overdue,
                        width: 12,
                        height: 12,
                        colorFilter: ColorFilter.mode(
                          Get.theme.colorScheme.error,
                          BlendMode.srcIn,
                        ),
                      ),
                      8.hspace,
                      Expanded(
                        child: Text(
                          TrConstants.connectionLostMsg.tr,
                          style: Get.textTheme.labelMedium,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    });
  }
}
