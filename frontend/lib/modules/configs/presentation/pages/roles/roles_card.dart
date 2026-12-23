import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/configs/presentation/controllers/configs_roles_tab_controller.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/designations/widgets/designations_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/buttons/primary_button.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section_title.dart';

class RolesCard extends GetView<ConfigsRolesTabController> {
  const RolesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          16.vspace,
          SectionTitle(
            title: TrConstants.roles.tr,
          ),
          16.vspace,
          controller.isInitializing.value
              ? const Center(
                  child: CircularProgressIndicator.adaptive(),
                )
              : ConstrainedBox(
                  constraints: BoxConstraints(minWidth: context.width),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          16.vspace,
                          DesignationsDropdown(
                            labelName: TrConstants.cro.tr,
                            hint: 'Select CRO Designation',
                            dropdownState: controller.croState.value,
                            onSelected: controller.onSelectCRO,
                            selectedValue: controller.cro?.value,
                            selectedId: controller.cro?.value.id,
                          ),
                          16.vspace,
                          DesignationsDropdown(
                            labelName: 'Admin',
                            hint: 'Select Admin Designation',
                            dropdownState: controller.adminState.value,
                            onSelected: controller.onSelectAdmin,
                            selectedValue: controller.admin?.value,
                            selectedId: controller.admin?.value.id,
                          ),
                          16.vspace,
                          Align(
                            alignment: Alignment.centerRight,
                            child: PrimaryButton.small(
                              label: TrConstants.update.tr,
                              isLoading: controller.isUpdatingRoles.value,
                              onPressed: controller.updateRoles,
                            ),
                          ),
                          16.vspace,
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
