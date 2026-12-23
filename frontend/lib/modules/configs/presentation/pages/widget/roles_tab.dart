import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/roles/roles_card.dart';

class RolesTab extends GetView<ConfigsController> {
  const RolesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingConfigs.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : const RolesCard(),
    );
  }
}
