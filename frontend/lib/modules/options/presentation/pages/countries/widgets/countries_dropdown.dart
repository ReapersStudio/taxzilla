import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/country.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/countries_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class CountriesDropdown extends GetView<CountriesDropdownController> {
  final TextFieldState dropdownState;
  final Country? selectedValue;
  final Function(Country?) onSelected;
  final bool isRequired;
  final bool enabled;

  const CountriesDropdown({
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
        enabled: !controller.isPermissionDenied.value && enabled,
        dropDownState: dropdownState,
        hint: TrConstants.country.tr,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id,
                name: selectedValue!.name,
              ),
        isLoading: controller.isFetchingCountries.value,
        items: controller.countries
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getCountryFromId(id)),
      ),
    );
  }
}
