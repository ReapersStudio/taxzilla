import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/client/presentation/controller/client_controller.dart';
import 'package:taxzilla_app/modules/external/presentation/pages/widgets/agents_labeled_dropdown.dart';
import 'package:taxzilla_app/modules/organizations/presentation/pages/employees/widgets/cros_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/dropdown/users_labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class ClientOtherInfo extends GetView<ClientController> {
  const ClientOtherInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.otherInfo.tr,
        isEditMode: controller.isEditOther.value,
        onPressedEdit: controller.editOther,
        children: [
          AgentsLabeledDropdown(
            labelName: TrConstants.agent.tr,
            hint: TrConstants.agent.tr,
            onSelected: controller.onSelectAgent,
            dropdownState: controller.agentState.value,
            enabled: controller.isEditOther.value,
            selectedValue: controller.selectedAgent?.value,
            onClear: controller.onClearAgent,
          ),
          16.vspace,
          CrosLabeledDropdown(
            labelName: TrConstants.cro.tr,
            hint: TrConstants.cro.tr,
            onSelected: controller.onSelectCro,
            selectedValue: controller.selectedCro?.value,
            dropdownState: controller.croState.value,
            enabled: controller.isEditOther.value,
          ),
          16.vspace,
          UsersLabeledDropdown(
            labelName: TrConstants.referredBy.tr,
            hint: TrConstants.referredBy.tr,
            enabled: controller.isEditOther.value,
            dropdownState: controller.referredByState.value,
            onSelected: controller.onSelectReferredBy,
            selectedValue: controller.referredBy?.value,
            onAddUser: controller.onAddUser,
            onClear: controller.clearReferredBy,
          ),
        ],
      ),
    );
  }
}
