import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/services/domain/entities/vertical.dart';
import 'package:taxzilla_app/modules/services/presentation/controllers/verticals_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class VerticalsLabeledDropdown extends GetView<VerticalsDropdownController> {
  final String labelName;
  final String hint;
  final TextStyle? hintStyle;
  final TextFieldState dropdownState;
  final Vertical? selectedValue;
  final String? valueName;
  final Function(Vertical?) onSelected;
  final Function()? onClear;
  final bool isRequired;
  final bool enabled;
  final bool enableFilter;
  final bool? showTrailingIcon;
  final bool showLabelName;
  final Color? inputDecorationThemeColor;

  const VerticalsLabeledDropdown({
    super.key,
    required this.labelName,
    required this.hint,
    required this.dropdownState,
    required this.onSelected,
    this.onClear,
    this.valueName,
    this.hintStyle,
    this.inputDecorationThemeColor,
    this.selectedValue,
    this.showTrailingIcon,
    this.isRequired = false,
    this.showLabelName = true,
    this.enabled = true,
    this.enableFilter = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      Vertical? selectedVertical =
          controller.getVerticalFromId(selectedValue?.id);

      bool isFetching = controller.isFetchingVerticals.value;

      return LabeledDropdown(
        hint: hint,
        hintStyle: hintStyle,
        labelName: labelName,
        showLabelName: showLabelName,
        isRequired: isRequired,
        enabled: enabled,
        dropDownState: dropdownState,
        inputDecorationThemeColor: inputDecorationThemeColor,
        onClear: onClear,
        enableFilter: enableFilter,
        isLoading: isFetching,
        selectedValue: selectedVertical == null
            ? null
            : LabeledDropdownValue(
                id: selectedVertical.id, name: selectedVertical.name),
        showTrailingIcon: showTrailingIcon == true &&
            !isFetching &&
            selectedVertical != null &&
            onClear != null,
        items: controller.verticals
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getVerticalFromId(id)),
      );
    });
  }
}
