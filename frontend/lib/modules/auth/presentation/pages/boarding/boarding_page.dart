import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/auth_controller.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/boarding/widgets/boarding_carousel.dart';

class BoardingPage extends GetView<AuthController> {
  const BoardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.isMobile
          ? Get.theme.scaffoldBackgroundColor
          : Get.theme.colorScheme.surface,
      body: Obx(
        () => Hero(
          tag: 'boarding_carousel',
          child: BoardingCarousel(
            isGetStartedVisible:
                controller.showGetStartedButton.value && context.isMobile,
          ),
        ),
      ),
    );
  }
}
