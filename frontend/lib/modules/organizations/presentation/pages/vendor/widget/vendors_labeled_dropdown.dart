import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/organizations/presentation/controller/vendors_dropdown_controller.dart';
import 'package:taxzilla_app/shared/domain/entities/filter_user_data.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class VendorsLabeledDropdown extends GetView<VendorsDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final FilterUserData? selectedValue;
  final Function(FilterUserData?) onSelected;
  final Function()? onClear;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;

  const VendorsLabeledDropdown({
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
        showProfile: true,
        onClear: onClear,
        isLoading: controller.isFetchingVendors.value,
        selectedValue: selectedValue?.toLabeledDropdownValue(),
        showTrailingIcon:
            !controller.isFetchingVendors.value && selectedValue != null,
        onChanged: controller.onChangeVendorDropdown,
        items:
            controller.vendors.map((e) => e.toLabeledDropdownValue()).toList(),
        onSelected: (id) => onSelected(controller.getVendorFromId(id)),
      ),
    );
  }
}
