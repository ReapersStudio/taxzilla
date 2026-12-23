import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/sub_industry.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/sub_industries_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class SubIndustriesDropdown extends GetView<SubIndustriesDropdownController> {
  final TextFieldState dropdownState;
  final SubIndustry? selectedValue;
  final Function(SubIndustry?) onSelected;
  final bool isRequired;
  final bool enabled;

  const SubIndustriesDropdown({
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
        enabled: enabled,
        dropDownState: dropdownState,
        hint: TrConstants.subIndustry.tr,
        isLoading: controller.isFetchingSubIndustries.value,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id,
                name: selectedValue!.name,
              ),
        items: controller.subIndustries
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getSubIndustryFromId(id)),
      ),
    );
  }
}
