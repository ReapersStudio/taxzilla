import 'package:flutter/material.dart';
import 'package:extension_kit/extension_kit.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/resources/enum/gender.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/employee_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/utils/extensions/text_field_state_extensions.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_text_field.dart';
import 'package:taxzilla_app/shared/presentation/widgets/section.dart';

class EmployeeBasicInfo extends GetView<EmployeeController> {
  const EmployeeBasicInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Section(
        title: TrConstants.basicInfo.tr,
        isEditMode: controller.isEditBasic.value,
        onPressedEdit: controller.editBasic,
        onPressedSave: controller.updateEmployeeBasicDetails,
        isSaveEnabled: controller.isEditBasic.value,
        children: [
          LabeledTextField(
            isRequired: true,
            labelName: TrConstants.employeeName.tr,
            keyboardType: TextInputType.name,
            fieldHintText: TrConstants.employeeNameHint.tr,
            textFieldState: controller.nameState.value,
            enabled: controller.isEditBasic.value,
            textInputAction: TextInputAction.next,
          ),
          16.vspace,
          LabeledDropdown(
            isRequired: true,
            dropDownState: controller.genderState.value,
            hint: TrConstants.gender.tr,
            enabled: controller.isEditBasic.value,
            selectedValue: controller.genderState.text.isEmpty
                ? null
                : LabeledDropdownValue(
                    id: controller.genderState.text,
                    name: controller.genderState.text,
                  ),
            items: Gender.values
                .map((e) => LabeledDropdownValue(id: e.name, name: e.name))
                .toList(),
            onSelected: controller.onGenderChange,
          ),
        ],
      ),
    );
  }
}
