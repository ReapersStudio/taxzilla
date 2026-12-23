import 'package:extension_kit/extension_kit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/account_controller.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/widget/account_basic_info_page.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/widget/account_contact_info_page.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/widget/account_other_info_page.dart';

class AccountInfoPage extends GetView<AccountController> {
  const AccountInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: 8.allPadding,
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(child: AccountBasicInfoPage()),
              8.hspace,
              const Expanded(child: AccountContactInfoPage()),
            ],
          ),
          16.vspace,
          const AccountOtherInfoPage()
        ],
      ),
    );
  }
}
