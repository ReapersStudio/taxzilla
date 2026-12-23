import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class ActivateDeactivateButton extends StatelessWidget {
  final bool isLoading;
  final Function() onActivateDeactivate;
  final bool isActivated;

  const ActivateDeactivateButton({
    super.key,
    this.isLoading = false,
    required this.isActivated,
    required this.onActivateDeactivate,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: 300.ms,
      child: SizedBox(
        width: Get.size.width,
        child: !isActivated
            ? PrimaryButton(
                label: TrConstants.activate.tr,
                onPressed: onActivateDeactivate,
                isLoading: isLoading,
              )
            : ErrorButton(
                label: TrConstants.deactivate.tr,
                onPressed: onActivateDeactivate,
                isLoading: isLoading,
              ),
      ),
    );
  }
}
