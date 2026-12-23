import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/domain/entities/branch.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/branches_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class BranchesLabeledDropdown extends GetView<BranchesDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final Branch? selectedValue;
  final Function(Branch?) onSelected;
  final Function()? onClear;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final String? country;
  final String? state;
  final String? district;

  const BranchesLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.onClear,
    this.selectedValue,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
    this.country,
    this.district,
    this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LabeledDropdown(
        hint: hint,
        labelName: labelName,
        showLabelName: showLabelName,
        isRequired: isRequired,
        enabled: enabled,
        dropDownState: dropdownState,
        onClear: onClear,
        isLoading: controller.isFetchingBranches.value,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id, name: selectedValue!.name),
        onChanged: (name) => controller.onChangeBranchDropdown(name,
            country: country, district: district, state: state),
        items: controller.branches
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getBranchFromId(id)),
      ),
    );
  }
}
