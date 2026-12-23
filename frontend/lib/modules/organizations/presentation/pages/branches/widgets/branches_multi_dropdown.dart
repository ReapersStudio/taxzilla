import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branches_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';

class BranchesMultiDropdown extends GetView<BranchesDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final List<Branch>? selectedValues;
  final Function(Branch?) onSelected;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;

  const BranchesMultiDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.selectedValues,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => MultiSelectLabeledDropdown(
        hint: hint,
        labelName: labelName,
        showLabelName: showLabelName,
        isRequired: isRequired,
        enabled: enabled,
        dropDownState: dropdownState,
        isLoading: controller.isFetchingBranches.value,
        selectedValues: selectedValues
            ?.map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        enableFilter: true,
        items: controller.branches
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getBranchFromId(id)),
        onChanged: controller.onChangeBranchDropdown,
      ),
    );
  }
}
