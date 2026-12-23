import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/pages/account/widget/create_account_card.dart';

class CreateAccountPage extends StatelessWidget {
  const CreateAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
          child: Padding(
        padding: 16.allPadding,
        child: const CreateAccountCard(
          showCloseButton: false,
        ),
      )),
    );
  }
}

class CreateAccountDialog extends StatelessWidget {
  const CreateAccountDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        width: (Get.context?.isPhone ?? false)
            ? Get.size.width
            : Get.size.width / 2,
        child: const SingleChildScrollView(child: CreateAccountCard()),
      ),
    );
  }
}
