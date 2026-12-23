import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';

class ActivateDeactivateButton extends GetView<EmployeeController> {
  const ActivateDeactivateButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingEmployee.value
          ? const SizedBox()
          : AnimatedSwitcher(
              duration: 300.ms,
              child: SizedBox(
                width: Get.size.width,
                child: controller.employee?.value.isActive == true
                    ? ErrorButton(
                        label: TrConstants.deactivate.tr,
                        onPressed: controller.onDeactivateEmployee,
                        isLoading: controller.isDeactivatingEmployee.value,
                      )
                    : PrimaryButton(
                        label: TrConstants.activate.tr,
                        onPressed: controller.onActivateEmployee,
                        isLoading: controller.isActivatingEmployee.value,
                      ),
              ),
            ),
    );
  }
}
