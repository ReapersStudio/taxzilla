import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/quote/quote_card.dart';

class DashboardTab extends GetView<ConfigsController> {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingConfigs.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : const QuoteCard(),
    );
  }
}
