import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/district.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/districts_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class DistrictsDropdown extends GetView<DistrictsDropdownController> {
  final TextFieldState dropdownState;
  final District? selectedValue;
  final Function(District?) onSelected;
  final bool isRequired;
  final bool enabled;

  const DistrictsDropdown({
    super.key,
    required this.dropdownState,
    required this.selectedValue,
    required this.onSelected,
    this.isRequired = false,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LabeledDropdown(
        isRequired: isRequired,
        enabled: enabled,
        dropDownState: dropdownState,
        hint: TrConstants.district.tr,
        isLoading: controller.isFetchingDistricts.value,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id,
                name: selectedValue!.name,
              ),
        items: controller.districts
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getDistrictsFromId(id)),
      ),
    );
  }
}
