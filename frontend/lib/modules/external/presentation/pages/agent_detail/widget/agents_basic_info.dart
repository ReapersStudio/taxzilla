import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/external/presentation/controllers/agent_controller.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/gender.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class AgentsBasicInfo extends GetView<AgentController> {
  const AgentsBasicInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isFetchingAgent.value
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Section(
              title: TrConstants.basicInfo.tr,
              isEditMode: controller.isEditBasic.value,
              onPressedEdit: controller.editBasic,
              onPressedSave: controller.updateBasicInfo,
              isLoading: controller.isUpdatingBasicInfo.value,
              isSaveEnabled: controller.isEditBasic.value,
              children: [
                LabeledTextField(
                  labelName: TrConstants.agentName.tr,
                  keyboardType: TextInputType.name,
                  fieldHintText: TrConstants.enterAgentName.tr,
                  textFieldState: controller.nameState.value,
                  enabled: controller.isEditBasic.value,
                  textInputAction: TextInputAction.next,
                ),
                16.vspace,
                LabeledDropdown(
                  dropDownState: controller.genderState.value,
                  hint: TrConstants.gender.tr,
                  enabled: controller.isEditBasic.value,
                  selectedValue: LabeledDropdownValue(id: '1', name: '2'),
                  items: Gender.values
                      .map(
                          (e) => LabeledDropdownValue(id: e.name, name: e.name))
                      .toList(),
                  onSelected: controller.onSelectGender,
                ),
              ],
            ),
    );
  }
}
