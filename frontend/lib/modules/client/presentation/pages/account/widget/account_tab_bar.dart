import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/account_info_page.dart';
import 'package:taxzilla_app/modules/document/presentation/pages/documents_of_account_page.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/custom_tab_bar.dart';

class AccountTabs extends GetView<AccountController> {
  const AccountTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingAccount.value
          ? const Center(
              child: CircularProgressIndicator.adaptive(),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (controller.tabController != null)
                  CustomTabBar(
                    tabController: controller.tabController!,
                    selectedIndex: controller.selectedTab.value,
                    onSelected: controller.onChangeTab,
                    tabs: [
                      TrConstants.info.tr,
                      TrConstants.documents.tr,
                    ],
                  ),
                8.vspace,
                Expanded(
                  child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: controller.tabController,
                    children: [
                      const AccountInfoPage(),
                      const DocumentsOfAccountPage(),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
