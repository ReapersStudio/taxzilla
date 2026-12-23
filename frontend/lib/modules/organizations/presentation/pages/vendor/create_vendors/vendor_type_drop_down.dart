import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/vendor_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/vendor_types_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/multi_select_labeled_dropdown.dart';

class VendorTypeDropDown extends GetView<VendorTypesDropdownController> {
  final bool enabled;
  final bool isRequired;
  final List<VendorType> selectedValues;
  final void Function(VendorType?) onSelected;

  const VendorTypeDropDown({
    super.key,
    this.enabled = true,
    this.isRequired = false,
    required this.onSelected,
    required this.selectedValues,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => MultiSelectLabeledDropdown(
        hint: TrConstants.vendorType.tr,
        enabled: enabled,
        isRequired: isRequired,
        showLabelName: true,
        enableFilter: true,
        enableSearch: true,
        showTrailingIcon: false,
        dropDownState: controller.vendorTypeState.value,
        items: controller.vendorTypes
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        selectedValues: selectedValues
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        isLoading: controller.isFetchingVendorTypes.value,
        onSelected: !enabled
            ? null
            : (id) => onSelected(controller.getVendorTypeFromId(id)),
        onChanged: controller.onChangedVendorTypeToDropdown,
      ),
    );
  }
}
