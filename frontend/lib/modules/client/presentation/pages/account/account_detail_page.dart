import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/widget/account_tab_bar.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/app_bar/detail_page_app_bar.dart';
import 'package:taxzilla_app/shared/presentation/widgets/layouts/glassmorphic_body.dart';

class AccountDetailPage extends GetView<AccountController> {
  const AccountDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GlassmorphicBody(
        child: Obx(
          () => controller.isFetchingAccount.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: 8.allPadding,
                      child: DetailPageAppBar(
                        title: TrConstants.accountDetails.tr,
                      ),
                    ),
                    const Expanded(
                      child: AccountTabs(),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
