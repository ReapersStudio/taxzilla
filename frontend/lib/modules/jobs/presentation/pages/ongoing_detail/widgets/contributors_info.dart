import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/cros_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/jobs/presentation/controllers/ongoing_task_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/pros_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ContributorsInfo extends GetView<OngoingTaskController> {
  const ContributorsInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingJob.value
          ? const Center(child: CircularProgressIndicator())
          : Section(
              title: 'Contributors',
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProsLabeledDropdown(
                  labelName: TrConstants.assignedTo.tr,
                  hint: TrConstants.assignedTo.tr,
                  dropdownState: controller.assignedToState.value,
                  selectedValue: controller.assignedEmployee?.value,
                  onSelected: controller.onSelectAssignTo,
                ),
                16.vspace,
                CrosLabeledDropdown(
                  labelName: TrConstants.cro.tr,
                  hint: TrConstants.cro.tr,
                  dropdownState: controller.croState.value,
                  selectedValue: controller.cro?.value,
                  onSelected: controller.onSelectCRO,
                  onClear: controller.clearCRO,
                ),
                16.vspace,
              ],
            ),
    );
  }
}
