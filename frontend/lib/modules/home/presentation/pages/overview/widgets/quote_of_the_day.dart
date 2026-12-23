import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';

class QuoteOfTheDay extends GetView<ConfigsController> {
  const QuoteOfTheDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Text(
        controller.isFetchingConfigs.value
            ? ''
            : controller.configs?.value.quoteOfTheDay ?? '',
        style: Get.textTheme.labelMedium,
      ),
    );
  }
}
