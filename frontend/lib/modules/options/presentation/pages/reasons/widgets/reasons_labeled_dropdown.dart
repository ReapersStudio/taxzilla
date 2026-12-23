import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/reason.dart';
import 'package:taxzilla_app/modules/options/domain/resources/reason_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/reasons_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class ReasonsLabeledDropdown extends GetView<ReasonsDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final Reason? selectedValue;
  final Function(Reason?) onSelected;
  final Function()? onClear;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final ReasonType type;

  const ReasonsLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    required this.type,
    this.onClear,
    this.selectedValue,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      List<Reason> reasons = controller.getReasonsOfType(type);

      return LabeledDropdown(
        hint: hint,
        labelName: labelName,
        showLabelName: showLabelName,
        isRequired: isRequired,
        enabled: !controller.isPermissionDenied.value && enabled,
        dropDownState: dropdownState,
        onClear: onClear,
        isLoading: controller.isFetchingReasons.value,
        requestFocusOnTap: false,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id, name: selectedValue!.reason),
        showTrailingIcon: !controller.isFetchingReasons.value &&
            selectedValue != null &&
            onClear != null,
        items: reasons
            .map((e) => LabeledDropdownValue(id: e.id, name: e.reason))
            .toList(),
        onSelected: (id) => onSelected(controller.getReasonFromId(id)),
      );
    });
  }
}
