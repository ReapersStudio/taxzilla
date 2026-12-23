import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/employees_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/error_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/secondary_button.dart';

class DeactivateEmployeeDialog extends GetView<EmployeeController> {
  const DeactivateEmployeeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Obx(
        () => controller.isFetchingEmployee.value
            ? const Center(child: CircularProgressIndicator.adaptive())
            : ConstrainedBox(
                constraints: const BoxConstraints(
                    maxHeight: 600, minWidth: 360, maxWidth: 400),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Are you sure you want to deactivate this employee?',
                      style: Get.textTheme.titleMedium,
                    ),
                    16.vspace,
                    EmployeesLabeledDropdown(
                      labelName: 'Migrate to',
                      hint: 'Select Employee to migrate',
                      isRequired: true,
                      dropdownState: controller.migrateToState.value,
                      onSelected: controller.onSelectMigrateTo,
                      selectedValue: controller.selectedMigrateTo?.value,
                    ),
                    16.vspace,
                    Row(
                      children: [
                        Expanded(
                          child: SecondaryButton.small(
                            label: 'Cancel',
                            onPressed: () => Navigator.pop(context, false),
                          ),
                        ),
                        8.hspace,
                        Expanded(
                          child: ErrorButton.small(
                            label: 'Deactivate',
                            onPressed: controller.deactivateEmployee,
                            isLoading: controller.isDeactivatingEmployee.value,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
