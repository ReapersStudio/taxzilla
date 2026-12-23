import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/industry.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/industries_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class IndustriesDropdown extends GetView<IndustriesDropdownController> {
  final TextFieldState dropdownState;
  final Industry? selectedValue;
  final Function(Industry?) onSelected;
  final bool isRequired;
  final bool enabled;

  const IndustriesDropdown({
    super.key,
    required this.dropdownState,
    required this.onSelected,
    this.isRequired = false,
    this.enabled = true,
    this.selectedValue,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => LabeledDropdown(
        isRequired: isRequired,
        enabled: !controller.isPermissionDenied.value && enabled,
        dropDownState: dropdownState,
        hint: TrConstants.industry.tr,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id,
                name: selectedValue!.name,
              ),
        isLoading: controller.isFetchingIndustries.value,
        items: controller.industries
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getIndustryFromId(id)),
      ),
    );
  }
}
