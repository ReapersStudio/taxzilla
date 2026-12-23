import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/designation.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/designations_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class DesignationsDropdown extends GetView<DesignationsDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final Designation? selectedValue;
  final String? selectedId;
  final Function(Designation?) onSelected;
  final Function()? onClear;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;

  const DesignationsDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.onClear,
    this.selectedId,
    this.selectedValue,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      Designation? selectedDesignation = selectedId != null
          ? controller.getDesignationFromId(selectedId)
          : selectedValue;
      return LabeledDropdown(
        hint: hint,
        labelName: labelName,
        showLabelName: showLabelName,
        isRequired: isRequired,
        enabled: enabled,
        dropDownState: dropdownState,
        onClear: onClear,
        isLoading: controller.isFetchingDesignations.value,
        selectedValue: selectedDesignation == null
            ? null
            : LabeledDropdownValue(
                id: selectedDesignation.id, name: selectedDesignation.name),
        onChanged: controller.onChangeDesignationDropdown,
        items: controller.designations
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getDesignationFromId(id)),
      );
    });
  }
}
