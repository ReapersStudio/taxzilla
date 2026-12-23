import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/service_controller.dart';
import 'package:taxzilla_app/shared/presentation/constants/app_sizes.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class ServiceActionButtons extends GetView<ServiceController> {
  const ServiceActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingService.value
          ? const SizedBox()
          : Padding(
              padding: 8.allPadding,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (controller.service != null) ...[
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: 300.ms,
                        child: SizedBox(
                          width: context.width,
                          child: controller.service?.value.isActive == true
                              ? ErrorButton(
                                  label: TrConstants.deactivate.tr,
                                  onPressed: controller.onActivateDeactivate,
                                  isLoading: controller
                                      .isActivatingOrDeactivating.value,
                                )
                              : PrimaryButton(
                                  label: TrConstants.activate.tr,
                                  onPressed: controller.onActivateDeactivate,
                                  isLoading: controller
                                      .isActivatingOrDeactivating.value,
                                ),
                        ),
                      ),
                    ),
                    16.hspace,
                  ],
                  Expanded(
                    child: SizedBox(
                      height: AppSizes.button,
                      width: context.width,
                      child: PrimaryButton(
                        onPressed: controller.createOrUpdateService,
                        isLoading: controller.isCreatingService.value ||
                            controller.isUpdating.value,
                        label: controller.service != null
                            ? TrConstants.updateService.tr
                            : TrConstants.createService.tr,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
