import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_controller.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/widget/dashboard_tab.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/widget/others_tab.dart';
import 'package:taxzilla_app/modules/configs/presentation/pages/widget/roles_tab.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/custom_tab_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';

class ConfigsPage extends GetView<ConfigsController> {
  const ConfigsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Obx(
          () => controller.isFetchingConfigs.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : Padding(
                  padding: 16.allPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Configs',
                        style: Get.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      16.vspace,
                      CustomTabBar(
                        padding: EdgeInsets.zero,
                        selectedIndex: controller.selectedTab.value,
                        tabController: controller.tabController,
                        tabs: [
                          TrConstants.dashboard.tr,
                          TrConstants.jobs.tr,
                          TrConstants.roles.tr,
                        ],
                        onSelected: controller.onChangeTab,
                      ),
                      Expanded(
                        child: TabBarView(
                          physics: const NeverScrollableScrollPhysics(),
                          controller: controller.tabController,
                          children: const [
                            DashboardTab(),
                            OthersTab(),
                            RolesTab(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
