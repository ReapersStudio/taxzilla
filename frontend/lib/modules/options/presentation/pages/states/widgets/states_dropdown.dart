import 'package:flutter/material.dart' hide State;
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/state.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/states_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/resources/translations/translation_constants.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class StatesDropdown extends GetView<StatesDropdownController> {
  final TextFieldState dropdownState;
  final State? selectedValue;
  final Function(State?) onSelected;
  final bool isRequired;
  final bool enabled;

  const StatesDropdown({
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
        hint: TrConstants.state.tr,
        isLoading: controller.isFetchingStates.value,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id,
                name: selectedValue!.name,
              ),
        items: controller.states
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getStateFromId(id)),
      ),
    );
  }
}
