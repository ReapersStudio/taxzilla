import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/auth/presentation/controller/auth_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class AuthWrapper extends GetView<AuthController> {
  final Widget child;

  const AuthWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(() {
          if (controller.isCheckingAuthState.value) {
            return const CircularProgressIndicator.adaptive();
          }

          if (controller.authSession?.value.isSignedIn != true) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Authentication Failed'),
                16.vspace,
                PrimaryButton(
                  label: TrConstants.retry.tr,
                  isLoading: controller.isCheckingAuthState.value,
                  onPressed: controller.checkAuthState,
                ),
              ],
            );
          }

          return child;
        }),
      ),
    );
  }
}
