import 'package:flutter/material.dart';
import 'package:flutter_kit/util/types/text_field_state.dart';
import 'package:get/get.dart';
import 'package:taxzilla_app/modules/options/domain/entities/doc_type.dart';
import 'package:taxzilla_app/modules/options/presentation/controller/doc_types_dropdown_controller.dart';
import 'package:taxzilla_app/shared/data/models/drop_down_value.dart';
import 'package:taxzilla_app/shared/presentation/widgets/inputs/labeled_dropdown.dart';

class DocTypesLabeledDropdown extends GetView<DocTypesDropdownController> {
  final String labelName;
  final String hint;
  final TextFieldState dropdownState;
  final DocType? selectedValue;
  final Function(DocType?) onSelected;
  final Function()? onClear;
  final bool isRequired;
  final bool enabled;
  final bool showLabelName;
  final bool? requestFocusOnTap;

  const DocTypesLabeledDropdown({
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
    this.requestFocusOnTap = true,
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
        onClear: onClear,
        isLoading: controller.isFetchingDocTypes.value,
        requestFocusOnTap: requestFocusOnTap,
        selectedValue: selectedValue == null
            ? null
            : LabeledDropdownValue(
                id: selectedValue!.id, name: selectedValue!.name),
        showTrailingIcon: !controller.isFetchingDocTypes.value &&
            selectedValue != null &&
            onClear != null,
        onChanged: controller.onChangedDocTypeToDropdown,
        items: controller.docTypes
            .map((e) => LabeledDropdownValue(id: e.id, name: e.name))
            .toList(),
        onSelected: (id) => onSelected(controller.getDocTypeFromId(id)),
      ),
    );
  }
}
