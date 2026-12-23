import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/sub_industries_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';

class SubIndustriesMultiDropdown
    extends GetView<SubIndustriesDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final List<SubIndustry>? selectedValues;
  final Function(SubIndustry?) onSelected;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;

  const SubIndustriesMultiDropdown({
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
        enabled: !controller.isPermissionDenied.value && enabled,
        dropDownState: dropdownState,
        isLoading: controller.isFetchingSubIndustries.value,
        selectedValues: selectedValues
            ?.map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        enableFilter: true,
        items: controller.subIndustries
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getSubIndustryFromId(id)),
      ),
    );
  }
}
